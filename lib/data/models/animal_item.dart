import 'package:flutter/material.dart';

enum AnimalGroup {
  wild('Wild Animals', '🦁'),
  domestic('Domestic', '🐶'),
  birds('Birds', '🦜'),
  sea('Sea Animals', '🐬'),
  insects('Insects', '🦋');

  final String label;
  final String emoji;
  const AnimalGroup(this.label, this.emoji);
}

class AnimalItem {
  final String id;
  final String name;
  final AnimalGroup group;
  final String emoji;
  final String soundText;
  final String habitat;
  final String funFact;
  final Color accentColor;

  const AnimalItem({
    required this.id,
    required this.name,
    required this.group,
    required this.emoji,
    required this.soundText,
    required this.habitat,
    required this.funFact,
    required this.accentColor,
  });
}
