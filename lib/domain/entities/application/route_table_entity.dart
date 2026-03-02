class RouteTableEntity {
  String type; // 默认路由 / 主机路由 / 网络路由
  String destination;
  String gateway;
  String device;
  String src;
  String scope;
  String table;

  RouteTableEntity({
    this.type = '',
    this.destination = '',
    this.gateway = '',
    this.device = '',
    this.src = '',
    this.scope = '',
    this.table = '',
  });

  // 静态解析方法
  static RouteTableEntity? fromRawLine(String line) {
    final parts = line.split(RegExp(r'\s+'));
    if (parts.isEmpty) return null;

    final entity = RouteTableEntity();
    bool hasData = false;

    int i = 0;
    while (i < parts.length) {
      final part = parts[i];

      if (part == 'default') {
        entity.destination = 'default';
        entity.type = '默认路由';
        hasData = true;
        i++;
      } else if (part == 'via') {
        if (i + 1 < parts.length) entity.gateway = parts[++i];
        hasData = true;
        i++;
      } else if (part == 'dev') {
        if (i + 1 < parts.length) entity.device = parts[++i];
        hasData = true;
        i++;
      } else if (part == 'src') {
        if (i + 1 < parts.length) entity.src = parts[++i];
        hasData = true;
        i++;
      } else if (part == 'scope') {
        if (i + 1 < parts.length) entity.scope = parts[++i];
        hasData = true;
        i++;
      } else if (part == 'table') {
        if (i + 1 < parts.length) entity.table = parts[++i];
        hasData = true;
        i++;
      } else if (part.contains('/') && entity.destination.isEmpty) {
        entity.destination = part;
        entity.type = '网络路由';
        hasData = true;
        i++;
      } else if (RegExp(r'^\d+\.\d+\.\d+\.\d+$').hasMatch(part) && entity.destination.isEmpty) {
        entity.destination = part;
        entity.type = '主机路由';
        hasData = true;
        i++;
      } else {
        i++;
      }
    }

    return hasData ? entity : null;
  }
}