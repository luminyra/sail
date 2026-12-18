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

  /// Whether a chat shows this message as an entry of its own: not the
  /// recall and edit events, which sail applies to their targets, nor
  /// attribute changes, which are the app's metadata.
  bool get isShown =>
      kind != MessageKind.MESSAGE_KIND_RECALL &&
      kind != MessageKind.MESSAGE_KIND_EDIT &&
      !isAttributesChange;
}
