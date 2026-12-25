import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:sail/sail.dart';
import 'package:sail_flutter/sail_flutter.dart';

import 'open_url.dart';
import 'words.dart';

/// The user's inbox at bell. What asks for something shows until when, and
/// once that is over or settled what came of it, with nothing left to press.
class InboxPage extends StatelessWidget {
  /// Creates the page.
  const InboxPage({super.key, required this.inbox});

  /// The inbox, which whoever made it disposes of.
  final InboxNotifier inbox;

  /// Opens what an item is about: here its `url`, if it has one. An app
  /// goes to a screen of its own by the item's `data`.
  Future<void> _open(BuildContext context, InboxItem item) async {
    if (!item.hasReadTime()) {
      unawaited(inbox.bell.markRead([item.id]).then<void>((_) {}, onError: (Object _) {}));
    }
    if (item.data['url'] case final url? when url.isNotEmpty) await openUrl(context, url);
  }

  Future<void> _readAll(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await inbox.bell.markAllRead(before: inbox.value.first.createTime.toDateTime());
    } on Exception catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(failure(e))));
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: inbox,
    builder: (context, _) => Scaffold(
      appBar: AppBar(
        title: const Text('Inbox'),
        actions: [
          TextButton(
            onPressed: inbox.unreadCount > 0 && inbox.value.isNotEmpty
                ? () => unawaited(_readAll(context))
                : null,
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: switch (inbox) {
        InboxNotifier(isLoaded: false, error: final e?) => Center(child: Text(failure(e))),
        InboxNotifier(isLoaded: false) => const Center(child: CircularProgressIndicator()),
        InboxNotifier(value: []) => const Center(child: Text('Nothing here yet.')),
        _ => ListView.separated(
          itemCount: inbox.value.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, i) {
            final item = inbox.value[i];
            return InboxTile(item: item, onOpen: () => unawaited(_open(context, item)));
          },
        ),
      },
    ),
  );
}

/// One item of the inbox.
class InboxTile extends StatelessWidget {
  /// Creates the tile, which calls [onOpen] while there is something to do.
  const InboxTile({super.key, required this.item, required this.onOpen});

  /// The item.
  final InboxItem item;

  /// Opens what the item is about.
  final VoidCallback onOpen;

  /// The words of an outcome. bell may add some.
  static String _outcome(String outcome) => switch (outcome) {
    '' => 'Done',
    'superseded' => 'Replaced by a newer one',
    'withdrawn' => 'No longer yours to decide',
    _ => outcome[0].toUpperCase() + outcome.substring(1).replaceAll('_', ' '),
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final state = item.todoState();
    final done = state != TodoState.open;
    final unread = !item.hasReadTime();
    final (icon, status) = switch (state) {
      TodoState.closed => (
        switch (item.outcome) {
          'approved' => Icons.check_circle_outline,
          'denied' => Icons.cancel_outlined,
          _ => Icons.remove_circle_outline,
        },
        '${_outcome(item.outcome)} · ${when(context, item.closeTime.toDateTime())}',
      ),
      TodoState.expired => (
        Icons.timer_off_outlined,
        'Time ran out · ${when(context, item.expireTime.toDateTime())}',
      ),
      TodoState.open when item.hasExpireTime() => (
        Icons.schedule,
        'Answer by ${when(context, item.expireTime.toDateTime())}',
      ),
      TodoState.open => (null, null),
    };
    final color = done ? scheme.onSurfaceVariant : scheme.primary;
    return ListTile(
      enabled: !done,
      onTap: done ? null : onOpen,
      leading: Badge(isLabelVisible: unread, child: const Icon(Icons.notifications_outlined)),
      title: Text(
        item.title,
        style: TextStyle(fontWeight: unread && !done ? FontWeight.w600 : null),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.body.isNotEmpty) Text(item.body),
          if (status != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Icon(icon, size: 16, color: color),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(status, style: TextStyle(color: color)),
                  ),
                ],
              ),
            ),
        ],
      ),
      trailing: done
          ? null
          : Text(
              when(context, item.createTime.toDateTime()),
              style: Theme.of(context).textTheme.bodySmall,
            ),
    );
  }
}
