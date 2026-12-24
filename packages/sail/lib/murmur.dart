/// murmur's feed for a signed-in user, with every murmur type under its own
/// name. sail.dart has those that an app meets, some as `FeedAttachment` and
/// the like, since lark, till and Flutter have the same names; import this
/// library with a prefix.
library;

export 'src/murmur/murmur_client.dart';
export 'src/proto/murmur/v1/feed.pb.dart' hide FeedServiceApi;
export 'src/proto/murmur/v1/resources.pb.dart';
