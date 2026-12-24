import 'package:stream_channel/stream_channel.dart';

import 'fake_crate.dart';

/// Runs a fake crate and its store on the VM for a page, and answers `seen`
/// with what they got.
Future<void> hybridMain(StreamChannel<Object?> channel) async {
  final fake = await FakeCrate.start();
  channel.sink.add('${fake.url}');
  channel.stream.listen((m) {
    if (m == 'fail') fake.failParts[2] = [(503, 'SlowDown')];
    if (m != 'seen') return;
    channel.sink.add({
      'puts': [for (final p in fake.puts) p.headers],
      'content': [for (final k in fake.files.keys) fake.content(k)],
      'errors': [for (final e in fake.errors) '$e'],
    });
  });
}
