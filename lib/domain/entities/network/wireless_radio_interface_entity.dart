class WirelessRadioInterfaceEntity {
  String ifname;
  String ssid;
  String bssid;
  String mode;
  String signal;
  String noise;
  String bitrate;
  String encryption;

  WirelessRadioInterfaceEntity({
    required this.ifname,
    required this.ssid,
    required this.bssid,
    required this.mode,
    required this.signal,
    required this.noise,
    required this.bitrate,
    required this.encryption,
  });
}