import 'counter_model.dart';

class CounterController {
  final CounterModel model;
  CounterController(this.model);

  void increment() => model.value++;
  void decrement() => model.value--;
  void reset() => model.value = 0;
}
