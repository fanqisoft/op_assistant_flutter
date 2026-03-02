import 'package:flutter/cupertino.dart';

class ApplicationItemEntity {
  final String label;
  final IconData icon;
  final bool isVisible;
  final String? routeName;

  ApplicationItemEntity({
    required this.label,
    required this.icon,
    this.isVisible = true,
    this.routeName,
  });
}