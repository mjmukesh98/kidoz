import 'package:flutter/material.dart';

class ColorLearningItem {
  final String name;
  final Color color;
  final Color darkShade;
  final String exampleObject;
  final String exampleEmoji;
  final String funDescription;

  const ColorLearningItem({
    required this.name,
    required this.color,
    required this.darkShade,
    required this.exampleObject,
    required this.exampleEmoji,
    required this.funDescription,
  });
}

enum ShapeKind {
  circle,
  square,
  triangle,
  rectangle,
  star,
  heart,
  oval,
  diamond,
}

class ShapeLearningItem {
  final String name;
  final ShapeKind kind;
  final Color color;
  final int sides;
  final String realWorldObject;
  final String realWorldEmoji;
  final String description;

  const ShapeLearningItem({
    required this.name,
    required this.kind,
    required this.color,
    required this.sides,
    required this.realWorldObject,
    required this.realWorldEmoji,
    required this.description,
  });
}
