import 'package:shared_preferences/shared_preferences.dart';
import '../models/counter_model.dart';

abstract class CounterLocalDataSource {
  Future<CounterModel> getLastCounter();
  Future<CounterModel> incrementCounter();
  Future<void> cacheCounter(CounterModel counter);
}

const CACHED_COUNTER = 'CACHED_COUNTER';

class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  final SharedPreferences sharedPreferences;

  CounterLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<CounterModel> getLastCounter() {
    final jsonString = sharedPreferences.getInt(CACHED_COUNTER) ?? 0;
    return Future.value(CounterModel(value: jsonString));
  }
   @override
  Future<CounterModel> incrementCounter() {
    final currentCounter = sharedPreferences.getInt(CACHED_COUNTER) ?? 0;
    final newCounter = currentCounter + 1;
    sharedPreferences.setInt(CACHED_COUNTER, newCounter);
    return Future.value(CounterModel(value: newCounter));
  }


  @override
  Future<void> cacheCounter(CounterModel counter) {
    return sharedPreferences.setInt(
      CACHED_COUNTER,
      counter.value,
    );
  }
}
