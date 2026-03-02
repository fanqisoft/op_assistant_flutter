class RequestBody {
  String jsonrpc;
  int id;
  String method;
  Map<String, dynamic> params;

  static const List<String> _keyOrder = ['sessionId', 'type', 'action', 'actionParams'];

  RequestBody({
    this.jsonrpc = "2.0",
    required this.id,
    this.method = "call",
    required this.params,
  });


  RequestBody.create({
    this.jsonrpc = "2.0",
    required this.id,
    this.method = "call",
    String? sessionId,
    required String type,
    required String action,
    required Map<String,dynamic> actionParams,
  }) : this.params = {
    'sessionId': sessionId,
    'type': type,
    'action': action,
    'actionParams': actionParams,
  };


  Map<String, dynamic> toJson() {
    return {
      'jsonrpc': jsonrpc,
      'id': id,
      'method': method,
      'params': _keyOrder
          .where((key) => params.containsKey(key)) // 过滤掉 Map 中不存在的 Key
          .map((key) => params[key])              // 提取 Value
          .toList(),
    };
  }

  factory RequestBody.fromJson(Map<String, dynamic> json) {
    return RequestBody(
      jsonrpc: json['jsonrpc'],
      id: json['id'],
      method: json['method'],
      params: Map.fromIterables(_keyOrder, json['params'] as List),
    );
  }
}