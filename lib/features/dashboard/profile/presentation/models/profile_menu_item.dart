import 'package:flutter/material.dart';

class ProfileMenuItem {
  const ProfileMenuItem({
    required this.title,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.textColor,
    this.showArrow = true,
  });

  final String title;
  final Widget icon;
  final VoidCallback onTap;

  final Color? iconColor;
  final Color? textColor;
  final bool showArrow;
}