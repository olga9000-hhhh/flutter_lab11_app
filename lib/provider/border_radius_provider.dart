import 'package:flutter/material.dart';

class BorderRadiusProvider extends ChangeNotifier {
  double topLeft = 40;
  double topRight = 40;
  double bottomLeft = 40;
  double bottomRight = 40;

  void setTopLeft(double value) {
    topLeft = value;
    notifyListeners();
  }

  void setTopRight(double value) {
    topRight = value;
    notifyListeners();
  }

  void setBottomLeft(double value) {
    bottomLeft = value;
    notifyListeners();
  }

  void setBottomRight(double value) {
    bottomRight = value;
    notifyListeners();
  }

  BorderRadius get radius => BorderRadius.only(
    topLeft: Radius.circular(topLeft),
    topRight: Radius.circular(topRight),
    bottomLeft: Radius.circular(bottomLeft),
    bottomRight: Radius.circular(bottomRight),
  );
}
