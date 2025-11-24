import 'package:flutter/material.dart';
import 'counter_intent.dart';
import 'counter_model.dart';

class CounterViewModel extends ChangeNotifier {
  CounterModel _state = const CounterModel(value: 0);

  CounterModel get state => _state;

  void onIntent(CounterIntent intent) {
    if (intent is IncrementIntent) {
      _state = _state.copyWith(value: _state.value + 1);
    } else if (intent is DecrementIntent) {
      _state = _state.copyWith(value: _state.value - 1);
    } else if (intent is ResetIntent) {
      _state = const CounterModel(value: 0);
    }
    notifyListeners();
  }
}
