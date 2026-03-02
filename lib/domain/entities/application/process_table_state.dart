import 'package:op_assistant/domain/entities/application/process_table_entity.dart';

class ProcessTableState {

  List<ProcessTableEntity> datas;

  Map<int,bool> expandedPids;

  ProcessTableState({
    required this.datas,
    required this.expandedPids,
  });

  // 方便克隆对象并修改状态
  ProcessTableState copyWith({required List<ProcessTableEntity> datas, required Map<int,bool> expandedPids}) {
    return ProcessTableState(
      datas: datas ?? this.datas,
      expandedPids: expandedPids ?? this.expandedPids,
    );
  }
}