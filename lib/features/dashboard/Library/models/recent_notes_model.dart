import 'package:flutter/material.dart';

class RecentNoteModel {
  const RecentNoteModel({
    required this.title,
    required this.date,
    required this.icon,
    this.onTap,
    this.onMore,
  });

  final String title;
  final String date;
  final Widget icon;

  final VoidCallback? onTap;
  final VoidCallback? onMore;
}