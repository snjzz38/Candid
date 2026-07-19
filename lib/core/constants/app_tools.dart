import 'package:flutter/material.dart';

/// A single image utility exposed on the home screen.
///
/// Each entry maps to a functional requirement / feature module
/// (see requirements §5 and the `lib/features/*` folders).
class AppTool {
  const AppTool({
    required this.id,
    required this.label,
    required this.icon,
    required this.routePath,
  });

  final String id;
  final String label;
  final IconData icon;
  final String routePath;
}

/// Tools shown in the home grid. Routes are placeholders until each feature
/// screen is implemented.
const List<AppTool> kAppTools = [
  AppTool(id: 'compress', label: 'Compress', icon: Icons.compress, routePath: '/compress'),
  AppTool(id: 'edit', label: 'Edit', icon: Icons.tune, routePath: '/edit'),
  AppTool(id: 'crop', label: 'Crop', icon: Icons.crop, routePath: '/crop'),
  AppTool(id: 'convert', label: 'Convert', icon: Icons.swap_horiz, routePath: '/convert'),
  AppTool(id: 'background_remove', label: 'Remove BG', icon: Icons.auto_fix_high, routePath: '/background-remove'),
  AppTool(id: 'pdf', label: 'PDF Tools', icon: Icons.picture_as_pdf, routePath: '/pdf'),
  AppTool(id: 'history', label: 'History', icon: Icons.history, routePath: '/history'),
  AppTool(id: 'settings', label: 'Settings', icon: Icons.settings, routePath: '/settings'),
];
