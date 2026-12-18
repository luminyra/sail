import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:sail/sail.dart';

/// The streams being written in a conversation, such as an agent's answer
/// as it grows, as a [ValueListenable] for a chat page: render each as a
/// placeholder bubble with a ValueListenableBuilder. The message that
/// finishes a stream arrives as an ordinary message and the stream leaves
/// the list.
///
/// Creating it tells the sync engine the conversation is open, which reads
/// its streams now and on each reconnect; [dispose] closes it.
///
/// ```dart
/// late final streams = LiveStreamsNotifier(sail.sync, conversationId);
/// ValueListenableBuilder(
///   valueListenable: streams,
///   builder: (context, live, _) => Column(children: [for (final s in live) Text(s.text)]),
/// );
/// ```
class LiveStreamsNotifier extends ValueNotifier<List<LiveStream>> {
  /// Follows the streams of [conversationId].
  LiveStreamsNotifier(this.sync, this.conversationId) : super(sync.streams(conversationId)) {
    _sub = sync.watchStreams(conversationId).listen((list) => value = list);
    unawaited(sync.openConversation(conversationId).then<void>((_) {}, onError: (Object _) {}));
  }

  /// The sync engine.
  final SyncEngine sync;

  /// The conversation.
  final Int64 conversationId;

  late final StreamSubscription<List<LiveStream>> _sub;

  @override
  void dispose() {
    unawaited(_sub.cancel());
    sync.closeConversation(conversationId);
    super.dispose();
  }
}
