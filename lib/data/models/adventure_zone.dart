import 'package:flutter/material.dart';

class AdventureZone {
  final String id;
  final String name;
  final String subtitle;
  final String mascotId;
  final String mascotName;
  final String route;
  final Color primaryColor;
  final Color secondaryColor;
  final String sceneryEmoji;
  final int requiredStarsToUnlock;
  final int totalLevels;
  final String rewardText;

  const AdventureZone({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.mascotId,
    required this.mascotName,
    required this.route,
    required this.primaryColor,
    required this.secondaryColor,
    required this.sceneryEmoji,
    required this.requiredStarsToUnlock,
    required this.totalLevels,
    required this.rewardText,
  });
}
