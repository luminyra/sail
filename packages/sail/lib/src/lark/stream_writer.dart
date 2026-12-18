import 'dart:async';
import 'dart:math';

import 'package:fixnum/fixnum.dart';

import '../errors.dart';
import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart' hide Stream;
import '../sync/sync_engine.dart' show newClientMsgId;
import 'lark_client.dart';

/// Writes a streaming message a piece at a time, such as an answer as a
/// model generates it, so that the other members watch it grow.
///
/// It numbers the pieces, so a piece retried after a lost answer lands
/// once, and it retries failures that may pass. Its calls take turns, so
/// pieces land in the order [append] was called.
///
/// ```dart
/// final w = await StreamWriter.start(sail.lark, conversationId, replyToSeq: question.seq);
/// await for (final piece in model.generate(prompt)) {
///   await w.append(piece);
/// }
/// final message = await w.finish();
/// ```
///
/// Failures that do not pass reach the caller as [SailException]s:
/// `LARK_TOO_MANY_STREAMS` from [start], `LARK_STREAM_ENDED` once lark ended
/// the stream (it expired idle, or the word filter rejected it), and
/// `LARK_STREAM_NOT_FOUND`. `LARK_STREAM_OUT_OF_ORDER` never does: the
/// writer reads the stream again and carries on from its next index.
class StreamWriter {
  StreamWriter._(this.lark, this._stream, this.duplicate, this.attempts, this.retryDelay)
    : _next = _stream.nextIndex;

  /// Starts a stream in [conversationId], or resumes the one started with
  /// [clientMsgId] before, such as after a crash: [duplicate] tells, and
  /// [append] carries on after the pieces lark has. [clientMsgId] names the
  /// message that finishing posts; a random one unless given.
  static Future<StreamWriter> start(
    LarkClient lark,
    Int64 conversationId, {
    String? clientMsgId,
    List<String> mentions = const [],
    bool mentionAll = false,
    Int64? replyToSeq,
    int attempts = 4,
    Duration retryDelay = const Duration(milliseconds: 250),
    Random? random,
  }) async {
    final req = StartStreamRequest(
      conversationId: conversationId,
      clientMsgId: clientMsgId ?? newClientMsgId(random),
      mentions: mentions,
      mentionAll: mentionAll,
      replyToSeq: replyToSeq,
    );
    // Starting again with the same client_msg_id returns the same stream.
    final res = await _retrying(attempts, retryDelay, () => lark.startStream(req));
    return StreamWriter._(lark, res.stream, res.duplicate, attempts, retryDelay);
  }

  /// lark's client.
  final LarkClient lark;

  /// Whether the stream had been started before with the same client
  /// message ID.
  final bool duplicate;

  /// How many times a call is tried while it fails for a reason that may
  /// pass.
  final int attempts;

  /// The wait before the first retry, doubled for each next one.
  final Duration retryDelay;

  LarkStream _stream;
  int _next;
  ({int index, String text})? _unsure;
  Future<void> _tail = Future.value();

  /// The stream as lark last returned it.
  LarkStream get stream => _stream;

  /// The stream's ID, which its deltas and its message name.
  Int64 get streamId => _stream.streamId;

  /// The stream's conversation.
  Int64 get conversationId => _stream.conversationId;

  /// The number of pieces lark has.
  int get nextIndex => _next;

  /// Appends [text], which must not be empty. A failure that may pass is
  /// retried with the same index, which lark applies once; when the
  /// retries run out the call fails, and the next call first finds out
  /// whether the piece landed and sends it again if not.
  Future<void> append(String text) => _serial(() async {
    await _settle();
    await _append(_next, text);
  });

  Future<void> _append(int index, String text) async {
    _unsure = (index: index, text: text);
    var i = index;
    var reread = false;
    var behind = false;
    while (true) {
      try {
        var tries = 0;
        final res = await _retrying(attempts, retryDelay, () {
          tries++;
          return lark.appendStream(conversationId, streamId, i, text);
        });
        _next = res.nextIndex;
        if (res.duplicate && tries == 1 && !behind) {
          // The first try of this piece was a duplicate: another writer of
          // the stream appended at that index, and lark kept theirs. Append
          // this piece after them.
          behind = true;
          i = _next;
          _unsure = (index: i, text: text);
          continue;
        }
        _unsure = null;
        return;
      } on SailException catch (e) {
        if (e.code != StreamErrors.outOfOrder || reread) {
          if (!_mayPass(e)) _unsure = null;
          rethrow;
        }
        // lark has fewer pieces than the writer counted: carry on from
        // its next index.
        reread = true;
        await _reread();
        i = _next;
        _unsure = (index: i, text: text);
      }
    }
  }

  /// Finds out whether a piece whose append failed landed, and appends it
  /// again if not.
  Future<void> _settle() async {
    final u = _unsure;
    if (u == null) return;
    await _reread();
    if (_next > u.index) {
      _unsure = null;
    } else {
      await _append(_next, u.text);
    }
  }

  Future<void> _reread() async {
    _stream = await _retrying(attempts, retryDelay, () => lark.getStream(conversationId, streamId));
    _next = _stream.nextIndex;
  }

  /// Posts the text as a TEXT message, with the stream's ID, and returns
  /// it. Finishing again returns the same message.
  Future<Message> finish() => _serial(() async {
    await _settle();
    try {
      return (await _retrying(
        attempts,
        retryDelay,
        () => lark.finishStream(conversationId, streamId, _next),
      )).message;
    } on SailException catch (e) {
      if (e.code != StreamErrors.outOfOrder) rethrow;
      await _reread();
      return (await _retrying(
        attempts,
        retryDelay,
        () => lark.finishStream(conversationId, streamId, _next),
      )).message;
    }
  });

  /// Ends the stream without a message, and returns it as it ended.
  Future<LarkStream> abort() => _serial(() async {
    _unsure = null;
    return _stream = await _retrying(
      attempts,
      retryDelay,
      () => lark.abortStream(conversationId, streamId),
    );
  });

  Future<T> _serial<T>(Future<T> Function() f) {
    final run = _tail.then((_) => f());
    _tail = run.then<void>((_) {}, onError: (Object _) {});
    return run;
  }

  static bool _mayPass(SailException e) =>
      e is DisconnectedException ||
      e.isTransient ||
      e.code.startsWith('PIER_') ||
      (e.status != null && e.status! >= 500);

  static Future<T> _retrying<T>(int attempts, Duration delay, Future<T> Function() f) async {
    for (var n = 1; ; n++) {
      try {
        return await f();
      } on SailException catch (e) {
        if (n >= attempts || !_mayPass(e)) rethrow;
      } on Exception {
        // The network failed under the HTTP client.
        if (n >= attempts) rethrow;
      }
      await Future<void>.delayed(delay * (1 << (n - 1)));
    }
  }
}
