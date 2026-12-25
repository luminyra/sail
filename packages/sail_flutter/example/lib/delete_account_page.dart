import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';

import 'open_url.dart';
import 'words.dart';

/// Deletes the user's account. First it tells them of subscriptions that go
/// on being charged by the App Store, and where to cancel them.
class DeleteAccountPage extends StatefulWidget {
  /// Creates the page.
  const DeleteAccountPage({super.key, required this.sail, required this.onDeleted});

  /// The client.
  final Sail sail;

  /// Called once the account is gone and the user signed out.
  final VoidCallback onDeleted;

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final _password = TextEditingController();
  List<Subscription> _open = const [];
  bool _checkedAgain = false;
  bool _busy = false;
  String? _error;

  /// Goes as far as it can: with [anyway], past the subscriptions shown.
  Future<void> _delete({bool anyway = false}) async {
    final shown = _open;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.sail.deleteAccount(
        password: _password.text,
        acknowledged: anyway ? [for (final s in shown) s.id] : const [],
      );
      widget.onDeleted();
      return;
    } on SubscriptionsContinue catch (e) {
      _checkedAgain = shown.isNotEmpty;
      _open = e.subscriptions;
    } on Exception catch (e) {
      // Those shown were canceled, or taken note of, when it came this far.
      _error = failure(e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final danger = FilledButton.styleFrom(
      backgroundColor: theme.colorScheme.error,
      foregroundColor: theme.colorScheme.onError,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Delete account')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Your account and everything in it are deleted for good.'),
          const SizedBox(height: 16),
          TextField(
            controller: _password,
            enabled: !_busy,
            obscureText: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Password',
              helperText: 'Leave it empty if your account has none.',
            ),
          ),
          if (_open.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('Cancel your subscription first', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            const Text(
              'Apple goes on charging you after your account is deleted. Only you can stop '
              'that, and we cannot remind you later.',
            ),
            const SizedBox(height: 8),
            for (final s in _open)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.autorenew),
                  title: Text(s.planId),
                  subtitle: s.hasCurrentPeriodEnd()
                      ? Text('Renews ${when(context, s.currentPeriodEnd.toDateTime())}')
                      : null,
                  trailing: TextButton(
                    onPressed: () => unawaited(openUrl(context, s.manageUrl)),
                    child: const Text('Cancel at Apple'),
                  ),
                ),
              ),
            if (_checkedAgain)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'Apple has not told us yet that it was canceled. That can take a minute.',
                ),
              ),
          ],
          if (_error case final e?)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(e, style: TextStyle(color: theme.colorScheme.error)),
            ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _open.isEmpty
                ? [
                    FilledButton(
                      style: danger,
                      onPressed: _busy ? null : () => unawaited(_delete()),
                      child: const Text('Delete account'),
                    ),
                  ]
                : [
                    FilledButton(
                      onPressed: _busy ? null : () => unawaited(_delete()),
                      child: const Text('I canceled it, delete my account'),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                      onPressed: _busy ? null : () => unawaited(_delete(anyway: true)),
                      child: const Text('Delete and keep paying Apple'),
                    ),
                  ],
          ),
        ],
      ),
    );
  }
}
