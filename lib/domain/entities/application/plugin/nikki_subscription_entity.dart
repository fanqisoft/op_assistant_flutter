class NikkiSubscriptionEntity {
  bool anonymous;
  String type;
  String filename;
  int index;
  String subscription_name;
  String url;
  String user_agent;
  String prefer;
  String expire;
  String upload;
  String download;
  String total;
  String used;
  String avaliable;
  String update;
  String success;

  NikkiSubscriptionEntity({
    required this.anonymous,
    required this.type,
    required this.filename,
    required this.index,
    required this.subscription_name,
    required this.url,
    required this.user_agent,
    required this.prefer,
    required this.expire,
    required this.upload,
    required this.download,
    required this.total,
    required this.used,
    required this.avaliable,
    required this.update,
    required this.success,
  });


  factory NikkiSubscriptionEntity.fromMap(Map<String, dynamic> map) {
    return NikkiSubscriptionEntity(
        anonymous: map['.anonymous'] ?? false,
        type: map['.type'] ?? '',
        filename: map['.name'] ?? '',
        index: map['.index'] ?? 0,
        subscription_name: map['name'] ?? '',
        url: map['url'] ?? '',
        user_agent: map['user_agent'] ?? '',
        prefer: map['prefer'] ?? '',
        expire: map['expire'] ?? '',
        upload: map['upload'] ?? '',
        download: map['download'] ?? '',
        total: map['total'] ?? '',
        used: map['used'] ?? '',
        avaliable: map['avaliable'] ?? '',
        update: map['update'] ?? '',
        success: map['success'] ?? '0',
    );
  }
}
