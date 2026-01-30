import 'package:flutter/material.dart';

import '../models/land_property.dart';

class LandService {
  static Future<List<LandProperty>> fetchLandProperties() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    return [
      LandProperty(
        id: 1,
        title: 'Agricultural Land in Pune',
        size: '5 acres',
        price: '₹5,00,00,000',
        location: 'Pune, Maharashtra',
        description: 'Fertile agricultural land with good irrigation facilities and road access.',
        type: 'Agricultural',
        posted: '2 days ago',
        image: 'assets/land_2.jpg',
      ),
      LandProperty(
        id: 2,
        title: 'Residential Plot in Mumbai',
        size: '2400 sq.ft.',
        price: '₹1,20,00,000',
        location: 'Mumbai, Maharashtra',
        description: 'Premium residential plot in developing area with all amenities nearby.',
        type: 'Residential',
        posted: '1 week ago',
        image: 'assets/ploat.jpg',
      ),
      // Add more properties as needed
    ];
  }

  static Future<Map<String, dynamic>> verifyLandDetails(Map<String, dynamic> details) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    return {
      'status': 'Verified',
      'owner_name': 'Rajesh Patil',
      'area': '2.5 acres',
      'village': details['village'] ?? 'Sample Village',
      'district': details['district'] ?? 'Pune',
      'state': details['state'] ?? 'Maharashtra',
      'land_type': 'Agricultural',
      'encumbrances': 'None',
      'last_updated': DateTime.now().toString(),
    };
  }

  static Future<double> estimatePrice({
    required String landType,
    required double area,
    required String location,
    required RangeValues priceRange,
  }) async {
    // Simple estimation logic
    await Future.delayed(const Duration(seconds: 1));
    double basePrice = (priceRange.start + priceRange.end) / 2;
    return basePrice * area;
  }
}