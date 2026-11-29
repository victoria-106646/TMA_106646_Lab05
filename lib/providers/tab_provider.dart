import 'package:flutter/foundation.dart';

class TabProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void updateIndex(int index) {
    if (index == _selectedIndex) return;

    _selectedIndex = index;
    notifyListeners();
  }
}
