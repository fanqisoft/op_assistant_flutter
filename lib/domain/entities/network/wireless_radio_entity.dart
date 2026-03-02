import 'package:op_assistant/domain/entities/network/wireless_radio_interface_entity.dart';

class WirelessRadioEntity {
  String name;
  String chip;
  String band;
  String channel;
  String width;
  String protocols;
  List<WirelessRadioInterfaceEntity> interfaces;

  WirelessRadioEntity({
    required this.name,
    required this.chip,
    required this.band,
    required this.channel,
    required this.width,
    required this.protocols,
    required this.interfaces,
  });
}