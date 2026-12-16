import 'package:flutter/material.dart';

enum HindiGroup {
  swar('स्वर', 'Vowels', '🪔'),
  vyanjan('व्यंजन', 'Consonants', '🦚'),
  ginti('गिनती', 'Numbers 1–10', '🔢'),
  rangAnimals('रंग व जानवर', 'Colors & Animals', '🦁');

  final String hindiLabel;
  final String englishLabel;
  final String emoji;

  const HindiGroup(this.hindiLabel, this.englishLabel, this.emoji);
}

class HindiItem {
  final String symbol;
  final String transliteration;
  final String word;
  final String wordTranslit;
  final String englishMeaning;
  final String emoji;
  final String spokenHindi;
  final String pronunciationGuide;
  final HindiGroup group;
  final Color cardColor;

  const HindiItem({
    required this.symbol,
    required this.transliteration,
    required this.word,
    required this.wordTranslit,
    required this.englishMeaning,
    required this.emoji,
    required this.spokenHindi,
    required this.pronunciationGuide,
    required this.group,
    required this.cardColor,
  });
}
