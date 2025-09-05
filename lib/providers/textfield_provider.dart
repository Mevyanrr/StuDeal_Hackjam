import 'package:flutter/material.dart';

class TextFieldProvider extends ChangeNotifier {
  final Map<String, bool> _fieldStatus = {};

  bool isFilled(String fieldKey) => _fieldStatus[fieldKey] ?? false;

  void updateText(String fieldKey, String value) {
    _fieldStatus[fieldKey] = value.isNotEmpty;
    notifyListeners();
  }
}
