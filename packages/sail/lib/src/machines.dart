/// Tells the IDs of machines, such as ward's `machine_<UUID>` subjects and
/// a backend's agents, from those of people, by prefix, as lark's
/// `users.machine_prefixes` does, so that a chat can mark bots.
class MachineIds {
  /// Matches IDs starting with one of [prefixes].
  const MachineIds([this.prefixes = defaultPrefixes]);

  /// lark's default: ward's machines.
  static const defaultPrefixes = ['machine_'];

  /// The prefixes; give the same as lark's `users.machine_prefixes`, such
  /// as `['machine_', 'agent:']`.
  final List<String> prefixes;

  /// Whether [id] is a machine's.
  bool isMachine(String id) => prefixes.any((p) => p.isNotEmpty && id.startsWith(p));
}
