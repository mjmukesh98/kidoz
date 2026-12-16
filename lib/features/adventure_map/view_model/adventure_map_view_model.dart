import 'package:flutter/foundation.dart';

class AdventureMapViewModel extends ChangeNotifier {
  double _scrollOffset = 0.0;

  double get scrollOffset => _scrollOffset;

  void updateScrollOffset(double offset) {
    if ((offset - _scrollOffset).abs() < 1.0) return;
    _scrollOffset = offset;
    notifyListeners();
  }
}
