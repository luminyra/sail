import 'package:fixnum/fixnum.dart';

import '../proto/lark/chat/v1/chat.pb.dart';
import '../proto/lark/chat/v1/resources.pb.dart';

/// A message the user sent that lark has not confirmed yet.
class PendingMessage {
  /// Creates an entry.
  PendingMessage({required this.request, required this.created, this.attempts = 0, this.error});

  /// The request, whose `clientMsgId` names the message: sending it again
  /// never posts it twice.
  final SendMessageRequest request;

  /// When the user sent it.
  final DateTime created;

  /// How many times sending it failed for a reason that may pass.
  int attempts;

  /// The code of a failure that will not pass, such as
  /// `PERMISSION_DENIED`; the message stays here until the app removes or
  /// retries it.
  String? error;

  /// The message's client ID.
  String get clientMsgId => request.clientMsgId;

  /// Whether sending failed for good.
  bool get failed => error != null;
}

/// Where sail keeps what it synced, so that the app shows conversations and
/// messages offline and resumes from where it stopped.
///
/// Implementations should pass the conformance suite in sail's
/// `test/support/store_conformance.dart`, as sail_sqlite does.
abstract interface class Store {
  /// The sync cursor, or null before the first sync.
  Future<String?> cursor();

  /// Saves the sync cursor; null forgets it.
  Future<void> setCursor(String? cursor);

  /// Adds or replaces a conversation, with its attributes.
  Future<void> putConversation(Conversation conversation);

  /// Returns a conversation, or null.
  Future<Conversation?> conversation(Int64 id);

  /// Returns every conversation, the most recently updated first.
  Future<List<Conversation>> conversations();

  /// Returns the conversations whose attribute [key] is [value], the most
  /// recently updated first: the stored side of ListConversations'
  /// attribute filter, for lists that work offline.
  Future<List<Conversation>> conversationsWithAttribute(String key, String value);

  /// Removes a conversation with its messages.
  Future<void> deleteConversation(Int64 id);

  /// Adds or replaces messages, by conversation and seq.
  Future<void> putMessages(List<Message> messages);

  /// Returns a message, or null.
  Future<Message?> message(Int64 conversationId, Int64 seq);

  /// Returns up to [limit] messages of a conversation before [beforeSeq],
  /// or the newest without it, in ascending seq order.
  Future<List<Message>> messages(Int64 conversationId, {Int64? beforeSeq, int limit = 50});

  /// The seq up to which the conversation has no gaps since sail started
  /// following it, 0 for none.
  Future<Int64> syncedSeq(Int64 conversationId);

  /// Saves the seq up to which the conversation has no gaps.
  Future<void> setSyncedSeq(Int64 conversationId, Int64 seq);

  /// Adds or replaces an outbox entry by its client message ID.
  Future<void> putPending(PendingMessage pending);

  /// Returns the outbox, oldest first.
  Future<List<PendingMessage>> outbox();

  /// Removes an outbox entry.
  Future<void> removePending(String clientMsgId);

  /// Forgets everything, as after a sign-out.
  Future<void> clear();
}
