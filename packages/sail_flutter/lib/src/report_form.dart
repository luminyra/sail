import 'package:flutter/foundation.dart';
import 'package:sail/sail.dart';

/// The state of a form with which the user reports what somebody else wrote,
/// lark's messages or murmur's posts and comments, to the people who operate
/// the app. The app draws it and words the kinds, which are those of lark's
/// `reports.kinds` and of murmur's `apps.reports.kinds`:
///
/// ```dart
/// final form = ReportForm.messages(sail.lark, conversationId, [message.seq]);
/// ListenableBuilder(
///   listenable: form,
///   builder: (context, _) => Column(children: [
///     for (final MapEntry(key: kind, value: words) in kinds.entries)
///       ListTile(
///         title: Text(words),
///         selected: form.kind == kind,
///         onTap: () => form.kind = kind,
///       ),
///     TextField(onChanged: (text) => form.note = text),
///     FilledButton(onPressed: form.canSubmit ? form.submit : null, child: Text('Report')),
///   ]),
/// );
/// ```
class ReportForm extends ChangeNotifier {
  /// Creates a form that [send] sends, whose answer says whether the user had
  /// an open report of the same already.
  ReportForm(this._send);

  /// Reports messages of a conversation, 1 to 20 by their [seqs].
  ReportForm.messages(LarkClient lark, Int64 conversationId, Iterable<Int64> seqs)
    : this(
        (kind, note) async =>
            (await lark.reportMessages(conversationId, seqs, kind: kind, note: note)).duplicate,
      );

  /// Reports a post.
  ReportForm.post(MurmurClient murmur, String postId)
    : this(
        (kind, note) async => (await murmur.reportPost(postId, kind: kind, note: note)).duplicate,
      );

  /// Reports a comment on a post.
  ReportForm.comment(MurmurClient murmur, String postId, String commentId)
    : this(
        (kind, note) async =>
            (await murmur.reportComment(postId, commentId, kind: kind, note: note)).duplicate,
      );

  /// The longest [note], in characters as the services count them.
  static const int maxNoteLength = 500;

  final Future<bool> Function(String kind, String note) _send;

  String? _kind;
  String _note = '';
  bool _sending = false;
  bool _sent = false;
  bool _duplicate = false;
  bool _disposed = false;
  SailException? _error;

  /// What is wrong, one of the app's kinds; null until the user chose.
  String? get kind => _kind;
  set kind(String? kind) {
    _kind = kind;
    _changed();
  }

  /// What the user adds in their own words.
  String get note => _note;
  set note(String note) {
    _note = note;
    _changed();
  }

  /// Whether [note] is longer than the services take. A text field counts an
  /// emoji of several characters as one, so its own limit does not do.
  bool get noteTooLong => _note.trim().runes.length > maxNoteLength;

  /// Whether the report is on its way.
  bool get isSending => _sending;

  /// Whether the operators have the report.
  bool get isSent => _sent;

  /// Whether the user had reported the same before, and that report, which
  /// is still open, stands: the kind and the note of this one are not kept.
  bool get isDuplicate => _duplicate;

  /// Why the last try failed, until the next one or a change.
  SailException? get error => _error;

  /// Whether [submit] would send the report now.
  bool get canSubmit => _kind != null && !noteTooLong && !_sending && !_sent;

  /// Sends the report, once, and returns whether the operators have it. A
  /// failure is in [error], and the user may try again.
  Future<bool> submit() async {
    if (!canSubmit) return _sent;
    _sending = true;
    _error = null;
    _notify();
    try {
      _duplicate = await _send(_kind!, _note.trim());
      _sent = true;
    } on SailException catch (e) {
      _error = e;
    } on Exception {
      // The network failed under the HTTP client.
      _error = const SailException('UNAVAILABLE');
    } finally {
      _sending = false;
      _notify();
    }
    return _sent;
  }

  void _changed() {
    _error = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
