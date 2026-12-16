import 'package:flutter/material.dart';

class LearningCategory {
  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final String route;
  final Color startColor;
  final Color endColor;
  final Color shadowColor;
  final String badgeText;

  const LearningCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.route,
    required this.startColor,
    required this.endColor,
    required this.shadowColor,
    this.badgeText = 'Explore',
  });
}
