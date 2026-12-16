import 'package:flutter/material.dart';

class AlphabetItem {
  final String letter;
  final String word;
  final String emoji;
  final String phonetic;
  final String funFact;
  final Color cardColor;

  const AlphabetItem({
    required this.letter,
    required this.word,
    required this.emoji,
    required this.phonetic,
    required this.funFact,
    required this.cardColor,
  });
}
