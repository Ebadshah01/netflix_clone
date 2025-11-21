import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  int currentIndex = 0;

   final urlImages = [
    'assets/images/srk.png',
    'assets/images/stranger_thing.png',
    'assets/images/money_heist.png',
    'assets/images/srk.png',
  ];

  void updateIndex(int index){
    currentIndex = index;
    notifyListeners();
  }

  int _selectedBottomIndex = 1;
  int get selectedBottomIndex => _selectedBottomIndex;

  void selectBottom(int index) {
    _selectedBottomIndex = index;
    notifyListeners();
  }
}