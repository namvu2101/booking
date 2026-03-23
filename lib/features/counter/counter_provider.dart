import 'package:flutter/material.dart';
import 'counter_model.dart';

class CounterProvider extends ChangeNotifier {
  final CounterModel _model = CounterModel();

  int get value => _model.value;

  void increment() {
    _model.value++;
    notifyListeners();
  }

  void decrement() {
    _model.value--;
    notifyListeners();
  }

  void reset() {
    _model.value = 0;
    notifyListeners();
  }
}
