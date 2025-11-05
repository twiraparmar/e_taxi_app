import 'dart:async';
import 'package:avees/utils/logger.dart';

class DebounceService {
  static final Map<String, Timer> _timers = {};
  
  /// Debounce a function call with a specified delay
  /// If the same key is called again before the delay expires, the previous call is cancelled
  static void debounce(String key, Duration delay, VoidCallback callback) {
    // Cancel previous timer if exists
    _timers[key]?.cancel();
    
    // Create new timer
    _timers[key] = Timer(delay, () {
      try {
        callback();
      } catch (e) {
        Log().d('Debounced callback error for key $key: $e');
      } finally {
        _timers.remove(key);
      }
    });
  }
  
  /// Debounce with immediate execution on first call
  static void debounceImmediate(String key, Duration delay, VoidCallback callback, {bool immediate = true}) {
    if (immediate && !_timers.containsKey(key)) {
      // Execute immediately on first call
      try {
        callback();
      } catch (e) {
        Log().d('Immediate debounced callback error for key $key: $e');
      }
    }
    
    // Debounce subsequent calls
    debounce(key, delay, callback);
  }
  
  /// Cancel a specific debounced call
  static void cancel(String key) {
    _timers[key]?.cancel();
    _timers.remove(key);
  }
  
  /// Cancel all debounced calls
  static void cancelAll() {
    for (Timer timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
  }
  
  /// Check if a debounced call is pending
  static bool isPending(String key) {
    return _timers.containsKey(key);
  }
  
  /// Get the number of pending debounced calls
  static int getPendingCount() {
    return _timers.length;
  }
}
