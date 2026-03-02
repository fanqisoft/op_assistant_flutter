class ExecStatusEntity {
  bool enabled;
  bool running;
  int start;
  int stop;

  ExecStatusEntity({
   required this.enabled,
   required this.running,
   required this.start,
   required this.stop,
  });

  ExecStatusEntity copyWith({
    bool? enabled,
    bool? running,
    int? start,
    int? stop
  }) {
    return ExecStatusEntity(
      enabled: enabled ?? this.enabled,
      running: running ?? this.running,
      start: start ?? this.start,
      stop: stop ?? this.stop,
    );
  }
}