class BandwidthEntity {
  double currentRxRate;  // 当前下载速度 = 实时速率
  double currentTxRate;  // 当前上传速度
  BandwidthEntity({
    this.currentRxRate = 0,
    this.currentTxRate = 0,
  });
}