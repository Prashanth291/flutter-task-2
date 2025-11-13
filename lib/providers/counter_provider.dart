import 'package:flutter/foundation.dart';

/// CounterProvider manages the counter state and business logic.
/// 
/// This class extends ChangeNotifier to provide state management
/// capabilities using the Provider pattern. It demonstrates proper
/// separation of business logic from UI.
class CounterProvider extends ChangeNotifier {
  // Private counter value
  int _counter = 0;

  /// Public getter for the counter value
  int get counter => _counter;

  /// Increment the counter by 1
  /// 
  /// Calls notifyListeners() to update all widgets listening to this provider
  void increment() {
    _counter++;
    notifyListeners();
  }

  /// Decrement the counter by 1
  /// 
  /// Calls notifyListeners() to update all widgets listening to this provider
  void decrement() {
    _counter--;
    notifyListeners();
  }

  /// Reset the counter to 0
  /// 
  /// Provides additional functionality to reset the counter state
  void reset() {
    _counter = 0;
    notifyListeners();
  }
}
