import 'package:flutter/material.dart';

class IconMapper {
  static IconData fromName(String name) {
    switch (name) {
      case 'edit_note':
        return Icons.edit_note_rounded;
      case 'local_fire_department':
        return Icons.local_fire_department_rounded;
      case 'bug_report':
        return Icons.bug_report_rounded;
      case 'flutter_dash':
        return Icons.flutter_dash_rounded;
      case 'task_alt':
        return Icons.task_alt_rounded;
      case 'psychology_alt':
        return Icons.psychology_alt_rounded;
      case 'trending_up':
        return Icons.trending_up_rounded;
      case 'check_circle':
        return Icons.check_circle_rounded;
      case 'rocket_launch':
        return Icons.rocket_launch_rounded;
      case 'bolt':
        return Icons.bolt_rounded;
      case 'workspace_premium':
        return Icons.workspace_premium_rounded;
      case 'calendar_month':
        return Icons.calendar_month_rounded;
      case 'menu_book':
        return Icons.menu_book_rounded;
      case 'map':
        return Icons.map_rounded;
      default:
        return Icons.circle_outlined;
    }
  }
}
