import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';

/// What went wrong, for the user.
String failure(Object e) => switch (e) {
  SailException(:final message) when message.isNotEmpty => message,
  SailException(:final code) => code,
  _ => 'No connection.',
};

/// A day and time of the user's own, such as "Dec 26, 6:30 PM".
String when(BuildContext context, DateTime time) {
  final words = MaterialLocalizations.of(context);
  final t = time.toLocal();
  return '${words.formatShortMonthDay(t)}, ${words.formatTimeOfDay(TimeOfDay.fromDateTime(t))}';
}
