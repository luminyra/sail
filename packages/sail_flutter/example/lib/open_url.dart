import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'open_url_io.dart' if (dart.library.js_interop) 'open_url_web.dart';

/// Opens [url] in the user's browser: a new tab of this one, or the desktop's.
/// On a phone, where that takes a plugin such as url_launcher, the demo copies
/// it instead and says so.
Future<void> openUrl(BuildContext context, String url) async {
  final messenger = ScaffoldMessenger.of(context);
  final uri = Uri.tryParse(url);
  // What comes from data opens a page and nothing else.
  if (uri == null || !const {'https', 'http'}.contains(uri.scheme)) return;
  if (await openInBrowser(uri)) return;
  await Clipboard.setData(ClipboardData(text: url));
  messenger.showSnackBar(SnackBar(content: Text('Copied $url. Open it in your browser.')));
}
