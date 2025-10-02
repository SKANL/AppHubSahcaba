import 'package:flutter/material.dart';

/// Modelo que representa cada app de práctica en el Hub
class AppItem {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String route;

  const AppItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.route,
  });
}
