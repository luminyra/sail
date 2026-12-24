import 'dart:convert';
import 'dart:io';

import 'package:stream_channel/stream_channel.dart';

/// Gives a page the addresses that tool/e2e.sh set, once ward allows the
/// page's origin, which the page sends.
Future<void> hybridMain(StreamChannel<Object?> channel) async {
  final env = Platform.environment;
  final origin = (await channel.stream.first)! as String;
  final client = HttpClient();
  final r = await client.postUrl(
    Uri.parse('${env['SAIL_E2E_BACKEND_WARD']}/v1/apps/${env['SAIL_E2E_APP']}:setAllowedOrigins'),
  );
  r.headers
    ..set('Authorization', 'Bearer ${env['SAIL_E2E_ADMIN']}')
    ..contentType = ContentType.json;
  r.write(
    jsonEncode({
      'allowedOrigins': [origin],
    }),
  );
  final res = await r.close();
  await res.drain<void>();
  client.close();
  channel.sink.add({
    'status': res.statusCode,
    for (final k in ['GATEWAY', 'WARD', 'APP', 'VERSIONS', 'CRATE', 'MURMUR'])
      k: env['SAIL_E2E_$k'] ?? '',
  });
}
