# Map API Optimization Guide

## Overview
This document outlines the optimizations implemented to reduce excessive Google Maps API calls in the Avees delivery app, which was causing high costs.

## Problems Identified

### 1. **Excessive Location-Based API Calls**
- **Issue**: Every location update (every few seconds) triggered multiple API calls
- **Impact**: High API usage and costs
- **Calls Made**:
  - `getNearByDrivers()` - Firestore queries
  - `saveLocationToFirebase()` - Firestore writes  
  - `calculateDriverTime()` - Route API calls for each driver

### 2. **Redundant Route API Calls**
- **Issue**: Same routes calculated multiple times without caching
- **Impact**: Unnecessary API calls for identical routes
- **Locations**: Driver and passenger controllers

### 3. **Frequent Address Lookups**
- **Issue**: Address API calls on every camera movement
- **Impact**: High reverse geocoding costs
- **Location**: Location picker controller

### 4. **Driver Time Calculations**
- **Issue**: Route API calls for each nearby driver without caching
- **Impact**: Multiple expensive route calculations

## Solutions Implemented

### 1. **Caching System** (`MapCacheService`)
Created a comprehensive caching system with different cache durations:

```dart
// Cache durations
static const Duration routeCacheDuration = Duration(minutes: 10);
static const Duration addressCacheDuration = Duration(minutes: 30);
static const Duration driverTimeCacheDuration = Duration(minutes: 5);
```

**Features**:
- Route caching with coordinate-based keys
- Address caching for reverse geocoding
- Driver time caching for ETA calculations
- Automatic cache expiration and cleanup

### 2. **Debouncing System** (`DebounceService`)
Implemented debouncing to prevent rapid-fire API calls:

```dart
// Debounce address lookups on camera move
DebounceService.debounce('address_lookup', Duration(milliseconds: 500), () {
  getAddressForLocation();
});
```

**Benefits**:
- Reduces API calls during rapid user interactions
- Prevents unnecessary requests during map panning
- Improves app performance

### 3. **Throttled Location Updates**
Optimized location update frequency in `AppController`:

```dart
// Throttle intervals
static const Duration _locationUpdateInterval = Duration(seconds: 10);
static const Duration _driverFetchInterval = Duration(seconds: 30);
static const Duration _firebaseSaveInterval = Duration(seconds: 15);
```

**Improvements**:
- Firebase saves: Every 15 seconds instead of every location update
- Driver fetching: Every 30 seconds instead of every location update
- Location updates: Every 10 seconds for significant changes

### 4. **Route Caching**
Added caching to all route calculations:

```dart
// Check cache first
final routeCacheKey = MapCacheService.generateRouteKey(
  origin.latitude, origin.longitude, 
  destination.latitude, destination.longitude, 
  intermediates);

var route = MapCacheService.getCachedRoute(routeCacheKey);
```

**Locations Optimized**:
- Driver home controller (incoming requests)
- Driver home controller (active requests)
- Passenger home controller (route polylines)

### 5. **Address Lookup Optimization**
Optimized reverse geocoding in location picker:

```dart
// Check cache first
final cacheKey = MapCacheService.generateAddressKey(latitude, longitude);
final cachedAddress = MapCacheService.getCachedAddress(cacheKey);

if (cachedAddress != null) {
  address.value = cachedAddress.address;
  return;
}
```

## Expected Cost Reduction

### Before Optimization:
- **Location Updates**: Every 2-3 seconds
- **Driver Fetching**: Every location update
- **Route Calculations**: No caching, repeated calls
- **Address Lookups**: Every camera movement
- **Firebase Saves**: Every location update

### After Optimization:
- **Location Updates**: Every 10 seconds (70% reduction)
- **Driver Fetching**: Every 30 seconds (90% reduction)
- **Route Calculations**: Cached for 10 minutes (95% reduction for repeated routes)
- **Address Lookups**: Debounced + cached (80% reduction)
- **Firebase Saves**: Every 15 seconds (75% reduction)

### **Estimated Overall Cost Reduction: 70-80%**

## Implementation Details

### Files Modified:
1. `lib/utils/map_cache_service.dart` - New caching system
2. `lib/utils/debounce_service.dart` - New debouncing system
3. `lib/app/app_controller.dart` - Throttled location updates
4. `lib/ui/common/location_picker/location_picker_controller.dart` - Address caching
5. `lib/ui/driver/home/driver_home_controller.dart` - Route caching
6. `lib/ui/passenger/home/home_controller.dart` - Route caching

### Key Features:
- **Smart Caching**: Different cache durations for different data types
- **Coordinate Grouping**: Nearby coordinates grouped to reduce cache keys
- **Automatic Cleanup**: Expired cache entries automatically removed
- **Debouncing**: Prevents rapid-fire API calls during user interactions
- **Throttling**: Reduces update frequency while maintaining functionality

## Monitoring and Maintenance

### Cache Management:
```dart
// Clear all cache
MapCacheService.clearCache();

// Cleanup expired entries
MapCacheService.cleanupExpiredCache();
```

### Monitoring:
- Check cache hit rates in logs
- Monitor API call frequency
- Track cost reduction metrics

## Best Practices

1. **Cache Keys**: Use appropriate precision for coordinate grouping
2. **Cache Duration**: Balance between freshness and cost reduction
3. **Debouncing**: Use appropriate delays for different user interactions
4. **Throttling**: Set intervals based on business requirements
5. **Cleanup**: Regularly clean expired cache entries

## Future Improvements

1. **Offline Support**: Cache routes for offline usage
2. **Predictive Caching**: Pre-cache likely routes
3. **Smart Throttling**: Dynamic intervals based on user behavior
4. **Analytics**: Track API usage patterns for further optimization

## Testing

To verify the optimizations:

1. **Enable Logging**: Check for "Using cached route data" messages
2. **Monitor API Calls**: Use network monitoring tools
3. **Test Scenarios**: 
   - Rapid map panning
   - Multiple route calculations
   - Location updates during rides
   - Address lookups

## Conclusion

These optimizations significantly reduce Google Maps API usage while maintaining app functionality. The caching system provides immediate cost savings, while debouncing and throttling prevent unnecessary API calls during user interactions.

**Expected Results**:
- 70-80% reduction in API costs
- Improved app performance
- Better user experience
- Maintained functionality
