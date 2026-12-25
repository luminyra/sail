import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sail_flutter/sail_flutter.dart';

import 'words.dart';

/// The words of the kinds that lark takes by default. An app has those of
/// its services' configuration here, and murmur's may be others.
const reportKinds = {
  'spam': 'Spam or a scam',
  'harassment': 'Harassment or bullying',
  'hate': 'Hate',
  'violence': 'Violence or threats',
  'sexual': 'Sexual content',
  'illegal': 'Something illegal',
  'other': 'Something else',
};

/// Asks the user what is wrong with [what], such as "message", and reports it
/// with [form], which it disposes of. Says so once the operators have it.
Future<void> showReportSheet(
  BuildContext context, {
  required ReportForm form,
  required String what,
  Map<String, String> kinds = reportKinds,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => ReportSheet(form: form, what: what, kinds: kinds),
  );
  if (sent != true) return;
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        form.isDuplicate
            ? 'You reported this before, and it is still being looked at.'
            : 'Thank you. The people who run this app will look at it.',
      ),
    ),
  );
}

/// The kinds to choose from, a note and the button that reports.
class ReportSheet extends StatefulWidget {
  /// Creates the sheet, which disposes of [form].
  const ReportSheet({super.key, required this.form, required this.what, required this.kinds});

  /// The report.
  final ReportForm form;

  /// What is reported, such as "message".
  final String what;

  /// The app's kinds and their words.
  final Map<String, String> kinds;

  @override
  State<ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<ReportSheet> {
  ReportForm get _form => widget.form;

  Future<void> _submit() async {
    if (await _form.submit() && mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _form,
    builder: (context, _) {
      final theme = Theme.of(context);
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Report this ${widget.what}', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'The people who run this app see it, and nobody else hears of it.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final MapEntry(key: kind, value: words) in widget.kinds.entries)
                  ChoiceChip(
                    label: Text(words),
                    selected: _form.kind == kind,
                    onSelected: _form.isSending ? null : (on) => _form.kind = on ? kind : null,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              enabled: !_form.isSending,
              minLines: 2,
              maxLines: 5,
              onChanged: (text) => _form.note = text,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: 'Anything to add? (optional)',
                errorText: _form.noteTooLong
                    ? 'At most ${ReportForm.maxNoteLength} characters.'
                    : null,
              ),
            ),
            if (_form.error case final e?)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(failure(e), style: TextStyle(color: theme.colorScheme.error)),
              ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: _form.isSending ? null : () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _form.canSubmit ? () => unawaited(_submit()) : null,
                  child: Text(_form.isSending ? 'Reporting…' : 'Report'),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
