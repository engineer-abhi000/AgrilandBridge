

class LocationService {
  static Future<Map<String, double>> getCurrentLocation() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    // Return mock location (Pune, India)
    return {
      'latitude': 18.5204,
      'longitude': 73.8567,
    };
  }

  static Future<String> getAddressFromCoordinates(double lat, double lng) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Return mock address based on coordinates
    if (lat == 18.5204 && lng == 73.8567) {
      return 'Pune, Maharashtra, India';
    } else if (lat == 19.0760 && lng == 72.8777) {
      return 'Mumbai, Maharashtra, India';
    } else if (lat == 19.9975 && lng == 73.7898) {
      return 'Nashik, Maharashtra, India';
    } else {
      return 'Agricultural Land near $lat, $lng';
    }
  }

  // Additional helper methods
  static Future<bool> checkLocationPermission() async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Mock permission granted
  }

  static Future<bool> isLocationEnabled() async {
    await Future.delayed(const Duration(seconds: 1));
    return true; // Mock location enabled
  }

  static Future<void> requestLocationPermission() async {
    await Future.delayed(const Duration(seconds: 2));
    // Mock permission request
  }
}