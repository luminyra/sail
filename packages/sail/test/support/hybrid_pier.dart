import 'package:stream_channel/stream_channel.dart';

import 'fake_gateway.dart';
import 'fake_lark.dart';
import 'fake_pier.dart';

/// Runs a fake pier on the VM for browser tests and sends its WebSocket
/// port; a message `push:<conv>` posts a pushed message from bob.
Future<void> hybridMain(StreamChannel<Object?> channel) async {
  final lark = FakeLark();
  final pier = FakePier(lark)..tokens['tok'] = 'ada';
  final server = await pier.listenWs();
  final conv = lark.createDirect('ada', 'bob');
  final gateway = await fakeGateway(pier);
  channel.sink.add({'port': server.port, 'conv': conv.toString(), 'gateway': gateway.port});
  channel.stream.listen((m) {
    if (m == 'push') lark.post(conv, 'bob', 'from the VM', push: true);
  });
}
