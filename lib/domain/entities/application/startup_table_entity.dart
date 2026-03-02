class StartupTableEntity {
  final String key;
  final int start;
  final bool enabled;
  final bool running;

  StartupTableEntity({
    required this.key,
    required this.start,
    required this.enabled,
    required this.running,
  });
}