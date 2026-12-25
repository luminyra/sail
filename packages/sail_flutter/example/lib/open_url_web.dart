import 'package:web/web.dart' as web;

/// Opens [uri] in a new tab, which cannot reach this one.
Future<bool> openInBrowser(Uri uri) async {
  web.window.open('$uri', '_blank', 'noopener');
  return true;
}
