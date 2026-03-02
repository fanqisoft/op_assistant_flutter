class ProcessTableEntity implements Comparable<ProcessTableEntity>{
  final int pid;
  final int ppid;
  final String user;
  final String stat;
  final String vsz;
  final String cpuStr; // 原始百分比字符串，如 "12.5%"
  final String mem;
  final String command;
  // 辅助字段
  final double cpuValue; // 转换后的数字，用于排序
  final String name;  // 线程名称
  final String displayMem;
  final double vszValue;  // 转换后的数字，用于排序


  ProcessTableEntity({
    required this.pid,
    required this.ppid,
    required this.user,
    required this.stat,
    required this.vsz,
    required this.cpuStr,
    required this.mem,
    required this.command,
    required this.cpuValue,
    required this.vszValue,
  }) : name = _parseProcessName(command),
        displayMem = _formatMemoryWithPercent(vszValue, mem);


  // 从 Map 构造实体的工厂方法
  factory ProcessTableEntity.fromMap(Map<String, dynamic> map) {
    // 解析 CPU 字符串
    final String rawCpu = map['%CPU']?.toString() ?? '0';
    final double parsedCpu = double.tryParse(rawCpu.replaceAll('%', '')) ?? 0.0;

    final String vszStr = map['VSZ']?.toString() ?? '';
    String cleanVsz = vszStr.replaceAll(RegExp(r'[^0-9.]'), '');
    double vszValue = 0;
    if(!vszStr.contains("m")){
      vszValue = double.parse(cleanVsz) / 1024;
    }else{
      vszValue = double.parse(cleanVsz);
    }

    return ProcessTableEntity(
      pid: int.tryParse(map['PID']?.toString() ?? '0') ?? 0,
      ppid: int.tryParse(map['PPID']?.toString() ?? '0') ?? 0,
      user: map['USER']?.toString() ?? '',
      stat: map['STAT']?.toString() ?? 'Unknown',
      vsz: vszStr,
      mem: map['%MEM']?.toString() ?? '',
      cpuStr: rawCpu,
      command: map['COMMAND']?.toString() ?? '',
      cpuValue: parsedCpu,
      vszValue: vszValue
    );
  }

  // 方便克隆对象并修改状态
  ProcessTableEntity copyWith({
    int? pid,
    int? ppid,
    String? user,
    String? stat,
    String? vsz,
    String? cpuStr,
    String? mem,
    String? command,
    double? cpuValue,
  }) {
    return ProcessTableEntity(
      pid: pid ?? this.pid,
      ppid: ppid ?? this.ppid,
      user: user ?? this.user,
      stat: stat ?? this.stat,
      vsz: vsz ?? this.vsz,
      cpuStr: cpuStr ?? this.cpuStr,
      mem: mem ?? this.mem,
      command: command ?? this.command,
      cpuValue: cpuValue ?? this.cpuValue,
      vszValue: vszValue ?? this.vszValue,
    );
  }

  static String _parseProcessName(String? command) {
    // 1. 处理空值情况
    if (command == null || command.isEmpty) {
      return 'Unknown';
    }

    // 2. 检查是否是内核进程（被中括号包裹）
    if (command.startsWith('[') && command.endsWith(']')) {
      return command;
    }

    // 3. 获取空格前的第一部分
    final firstPart = command.split(' ').first;

    // 4. 如果包含路径分隔符，提取最后的文件名,其他情况直接返回第一部分
    return firstPart.contains('/') ? firstPart.split('/').last : firstPart;
  }

  @override
  int compareTo(ProcessTableEntity other) {
    int result = other.cpuValue.compareTo(this.cpuValue);
    if (result == 0) {
      return other.vszValue.compareTo(this.vszValue);
    }
    return result;
  }

  static String _formatMemoryWithPercent(double vszValue, String memPercent) {
    if (vszValue == '0') return "0.0MB";
    final String p = memPercent.contains('%') ? memPercent : '$memPercent%';

    // 建议在返回字符串中体现 "V" 代表 Virtual
    return "${vszValue.toStringAsFixed(1)}MB(V) ($p)";
  }

}