import 'package:flutter/material.dart';

class RewardBadge {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final Color color;
  final int requiredStars;

  const RewardBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.color,
    required this.requiredStars,
  });
}

class UnlockableCompanion {
  final String id;
  final String name;
  final String role;
  final String funQuote;
  final int unlockStars;
  final Color color;

  const UnlockableCompanion({
    required this.id,
    required this.name,
    required this.role,
    required this.funQuote,
    required this.unlockStars,
    required this.color,
  });
}
