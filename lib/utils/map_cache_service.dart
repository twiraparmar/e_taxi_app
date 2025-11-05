import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:avees/data/repository/response_models/route_model.dart';
import 'package:avees/data/repository/response_models/geo_address_model.dart';
import 'package:avees/utils/logger.dart';

class MapCacheService {
  static const String _routeCacheKey = 'route_cache';
  static const String _addressCacheKey = 'address_cache';
  static const String _driverTimeCacheKey = 'driver_time_cache';
  
  // Cache duration constants
  static const Duration routeCacheDuration = Duration(minutes: 10);
  static const Duration addressCacheDuration = Duration(minutes: 30);
  static const Duration driverTimeCacheDuration = Duration(minutes: 5);
  
  static final GetStorage _storage = GetStorage();
  
  /// Cache route data with a key based on origin and destination coordinates
  static String generateRouteKey(double originLat, double originLng, 
      double destLat, double destLng, List<Map<String, double>>? intermediates) {
    // Round coordinates to 4 decimal places to group nearby locations
    String originKey = '${originLat.toStringAsFixed(4)},${originLng.toStringAsFixed(4)}';
    String destKey = '${destLat.toStringAsFixed(4)},${destLng.toStringAsFixed(4)}';
    String intermediateKey = '';
    
    if (intermediates != null && intermediates.isNotEmpty) {
      intermediateKey = intermediates.map((i) => 
        '${i['lat']!.toStringAsFixed(4)},${i['lng']!.toStringAsFixed(4)}').join('|');
    }
    
    return '${originKey}_${destKey}_$intermediateKey';
  }
  
  /// Cache address data with a key based on coordinates
  static String generateAddressKey(double lat, double lng) {
    // Round coordinates to 3 decimal places (about 100m precision)
    return '${lat.toStringAsFixed(3)},${lng.toStringAsFixed(3)}';
  }
  
  /// Cache driver time data
  static String generateDriverTimeKey(double originLat, double originLng, 
      double destLat, double destLng) {
    return '${originLat.toStringAsFixed(4)},${originLng.toStringAsFixed(4)}_${destLat.toStringAsFixed(4)},${destLng.toStringAsFixed(4)}';
  }
  
  /// Store route in cache
  static Future<void> cacheRoute(String key, Route route) async {
    try {
      final cacheData = {
        'route': route.toJson(),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      await _storage.write('$_routeCacheKey$key', jsonEncode(cacheData));
    } catch (e) {
      Log().d('Failed to cache route: $e');
    }
  }
  
  /// Get cached route if still valid
  static Route? getCachedRoute(String key) {
    try {
      final cachedData = _storage.read('$_routeCacheKey$key');
      if (cachedData != null) {
        final data = jsonDecode(cachedData);
        final timestamp = DateTime.fromMillisecondsSinceEpoch(data['timestamp']);
        
        if (DateTime.now().difference(timestamp) < routeCacheDuration) {
          return Route.fromJson(data['route']);
        } else {
          // Remove expired cache
          _storage.remove('$_routeCacheKey$key');
        }
      }
    } catch (e) {
      Log().d('Failed to get cached route: $e');
    }
    return null;
  }
  
  /// Store address in cache
  static Future<void> cacheAddress(String key, GeoAddress address) async {
    try {
      final cacheData = {
        'address': address.toJson(),
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      await _storage.write('$_addressCacheKey$key', jsonEncode(cacheData));
    } catch (e) {
      Log().d('Failed to cache address: $e');
    }
  }
  
  /// Get cached address if still valid
  static GeoAddress? getCachedAddress(String key) {
    try {
      final cachedData = _storage.read('$_addressCacheKey$key');
      if (cachedData != null) {
        final data = jsonDecode(cachedData);
        final timestamp = DateTime.fromMillisecondsSinceEpoch(data['timestamp']);
        
        if (DateTime.now().difference(timestamp) < addressCacheDuration) {
          return GeoAddress.fromJson(data['address']);
        } else {
          // Remove expired cache
          _storage.remove('$_addressCacheKey$key');
        }
      }
    } catch (e) {
      Log().d('Failed to get cached address: $e');
    }
    return null;
  }
  
  /// Store driver time in cache
  static Future<void> cacheDriverTime(String key, int durationSeconds) async {
    try {
      final cacheData = {
        'duration': durationSeconds,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };
      await _storage.write('$_driverTimeCacheKey$key', jsonEncode(cacheData));
    } catch (e) {
      Log().d('Failed to cache driver time: $e');
    }
  }
  
  /// Get cached driver time if still valid
  static int? getCachedDriverTime(String key) {
    try {
      final cachedData = _storage.read('$_driverTimeCacheKey$key');
      if (cachedData != null) {
        final data = jsonDecode(cachedData);
        final timestamp = DateTime.fromMillisecondsSinceEpoch(data['timestamp']);
        
        if (DateTime.now().difference(timestamp) < driverTimeCacheDuration) {
          return data['duration'];
        } else {
          // Remove expired cache
          _storage.remove('$_driverTimeCacheKey$key');
        }
      }
    } catch (e) {
      Log().d('Failed to get cached driver time: $e');
    }
    return null;
  }
  
  /// Clear all map-related cache
  static Future<void> clearCache() async {
    try {
      final keys = _storage.getKeys();
      for (String key in keys) {
        if (key.startsWith(_routeCacheKey) || 
            key.startsWith(_addressCacheKey) || 
            key.startsWith(_driverTimeCacheKey)) {
          await _storage.remove(key);
        }
      }
    } catch (e) {
      Log().d('Failed to clear cache: $e');
    }
  }
  
  /// Clean up expired cache entries
  static Future<void> cleanupExpiredCache() async {
    try {
      final keys = _storage.getKeys();
      final now = DateTime.now();
      
      for (String key in keys) {
        if (key.startsWith(_routeCacheKey) || 
            key.startsWith(_addressCacheKey) || 
            key.startsWith(_driverTimeCacheKey)) {
          
          final cachedData = _storage.read(key);
          if (cachedData != null) {
            final data = jsonDecode(cachedData);
            final timestamp = DateTime.fromMillisecondsSinceEpoch(data['timestamp']);
            
            Duration cacheDuration;
            if (key.startsWith(_routeCacheKey)) {
              cacheDuration = routeCacheDuration;
            } else if (key.startsWith(_addressCacheKey)) {
              cacheDuration = addressCacheDuration;
            } else {
              cacheDuration = driverTimeCacheDuration;
            }
            
            if (now.difference(timestamp) > cacheDuration) {
              await _storage.remove(key);
            }
          }
        }
      }
    } catch (e) {
      Log().d('Failed to cleanup expired cache: $e');
    }
  }
}
