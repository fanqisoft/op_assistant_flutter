class DiskInfoEntity {
  String device;
  String mount;
  String totalSize;
  String usedSize;
  String freeSize;
  String usagePercent;

  DiskInfoEntity({
    this.device = '--',
    this.mount = '--',
    this.totalSize = '',
    this.usedSize = '',
    this.freeSize = '',
    this.usagePercent = '',
  });
}