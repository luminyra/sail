/// crate's files for a signed-in user, with every crate type under its own
/// name. sail.dart has those that an app meets, some as `CrateFile` and the
/// like, since `File` is dart:io's; import this library with a prefix.
library;

export 'src/crate/crate_client.dart';
export 'src/crate/file_upload.dart' hide FileUpload;
export 'src/proto/crate/v1/crate.pb.dart' hide BackendServiceApi, FileServiceApi;
export 'src/proto/crate/v1/resources.pb.dart';
