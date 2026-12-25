import 'package:fixnum/fixnum.dart';

import '../lark/lark_client.dart';
import '../proto/lark/chat/v1/resources.pb.dart' hide Stream;

/// A streaming message being written, such as an agent's answer, as this
/// device has it: what a chat shows as a growing placeholder until the
/// message that finishes it arrives.
class LiveStream {
  /// Creates a snapshot.
  const LiveStream({
    required this.streamId,
    required this.conversationId,
    required this.senderId,
    required this.text,
    required this.nextIndex,
    this.replyToSeq = Int64.ZERO,
    this.mentions = const [],
    this.mentionAll = false,
    this.createTime,
    this.expireTime,
  });

  /// The snapshot of lark's stream [s].
  factory LiveStream.of(LarkStream s) => LiveStream(
    streamId: s.streamId,
    conversationId: s.conversationId,
    senderId: s.senderId,
    text: s.text,
    nextIndex: s.nextIndex,
    replyToSeq: s.replyToSeq,
    mentions: List.unmodifiable(s.mentions),
    mentionAll: s.mentionAll,
    createTime: s.hasCreateTime() ? s.createTime.toDateTime() : null,
    expireTime: s.hasExpireTime() ? s.expireTime.toDateTime() : null,
  );

  /// The stream's ID, which its message carries as `streamId`.
  final Int64 streamId;

  /// The conversation.
  final Int64 conversationId;

  /// Who writes it.
  final String senderId;

  /// The text so far.
  final String text;

  /// How many pieces [text] holds.
  final int nextIndex;

  /// The message the final message answers, 0 for none.
  final Int64 replyToSeq;

  /// Whom the final message mentions.
  final List<String> mentions;

  /// Whether the final message mentions everyone.
  final bool mentionAll;

  /// When the sender started it.
  final DateTime? createTime;

  /// When lark ends it unless the sender appends again.
  final DateTime? expireTime;

  /// A copy with the given fields changed.
  LiveStream copyWith({String? text, int? nextIndex, DateTime? expireTime}) => LiveStream(
    streamId: streamId,
    conversationId: conversationId,
    senderId: senderId,
    text: text ?? this.text,
    nextIndex: nextIndex ?? this.nextIndex,
    replyToSeq: replyToSeq,
    mentions: mentions,
    mentionAll: mentionAll,
    createTime: createTime,
    expireTime: expireTime ?? this.expireTime,
  );

  @override
  String toString() => 'LiveStream($streamId, $senderId, $nextIndex pieces, "$text")';
}

/// What a chat shows of messages.
extension MessageDisplay on Message {
  /// Whether this is an ATTRIBUTES_CHANGED system message: the app's
  /// backend changed the conversation's attributes, which sail applied to
  /// the stored conversation.
  bool get isAttributesChange =>
      kind == MessageKind.MESSAGE_KIND_SYSTEM &&
      system.type == SystemEventType.SYSTEM_EVENT_TYPE_ATTRIBUTES_CHANGED;

  /// Whether this message is of a kind that sail does not know, from a
  /// newer lark. sail keeps it as it came.
  bool get isUnknownKind => kind == MessageKind.MESSAGE_KIND_UNSPECIFIED;

  /// Whether this is of the kinds that users send, which count as unread.
  bool get countsAsUnread =>
      kind.value >= MessageKind.MESSAGE_KIND_TEXT.value &&
      kind.value <= MessageKind.MESSAGE_KIND_CUSTOM.value;

  /// Whether the user [userId] can report this message to the app's
  /// operators with `LarkClient.reportMessages`: one that somebody else sent
  /// and nobody recalled.
  bool canReport(String? userId) => countsAsUnread && !recalled && senderId != userId;

  /// Whether a chat shows this message as an entry of its own: not the
  /// recall, edit and reaction events, which sail applies to their targets,
  /// nor attribute changes, which are the app's metadata. One of an unknown
  /// kind shows when it has a text or an attachment and changes no other
  /// message.
  bool get isShown => switch (kind) {
    MessageKind.MESSAGE_KIND_RECALL ||
    MessageKind.MESSAGE_KIND_EDIT ||
    MessageKind.MESSAGE_KIND_REACTION => false,
    MessageKind.MESSAGE_KIND_UNSPECIFIED =>
      targetSeq == Int64.ZERO && (text.isNotEmpty || hasAttachment() || hasCustom()),
    _ => !isAttributesChange,
  };
}
