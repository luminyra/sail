import 'dart:io';

/// Opens [uri] with the desktop's opener, and returns whether that worked.
Future<bool> openInBrowser(Uri uri) async {
  final (program, arguments) = switch (Platform.operatingSystem) {
    'macos' => ('/usr/bin/open', <String>[]),
    'linux' => ('xdg-open', <String>[]),
    'windows' => ('rundll32', ['url.dll,FileProtocolHandler']),
    _ => ('', <String>[]),
  };
  if (program.isEmpty) return false;
  try {
    return (await Process.run(program, [...arguments, '$uri'])).exitCode == 0;
  } on ProcessException {
    return false;
  }
}
