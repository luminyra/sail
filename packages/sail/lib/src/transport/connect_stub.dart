import 'transport.dart';

/// Opens a transport; this platform has no sockets.
Future<Transport> connect(Uri uri) =>
    throw UnsupportedError('sail has no transport on this platform');
