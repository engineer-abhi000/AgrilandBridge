import 'package:flutter/material.dart';
import '../../app_localizations.dart';
import 'property_details_page.dart';

class LandPropertiesPage extends StatelessWidget {
  const LandPropertiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> properties = [
      {
        'id': 1,
        'title': 'Agricultural Land in Pune',
        'size': '5 acres',
        'price': '₹5,00,00,000',
        'location': 'Pune, Maharashtra',
        'description': 'Fertile agricultural land with good irrigation facilities and road access.',
        'type': 'Agricultural',
        'posted': '2 days ago',
        'image': 'assets/land6.jpg',
      },
      {
        'id': 2,
        'title': 'Residential Plot in Mumbai',
        'size': '2400 sq.ft.',
        'price': '₹1,20,00,000',
        'location': 'Mumbai, Maharashtra',
        'description': 'Premium residential plot in developing area with all amenities nearby.',
        'type': 'Residential',
        'posted': '1 week ago',
        'image': 'assets/commertial_ploat.jpg',
      },
      {
        'id': 3,
        'title': 'Commercial Land in Nagpur',
        'size': '1 acre',
        'price': '₹7,50,00,000',
        'location': 'Nagpur, Maharashtra',
        'description': 'Commercial land on main road with high visibility and heavy footfall.',
        'type': 'Commercial',
        'posted': '3 days ago',
        'image': 'assets/ploat.jpg',
      },
      {
        'id': 4,
        'title': 'Farm Land in Nashik',
        'size': '10 acres',
        'price': '₹8,00,00,000',
        'location': 'Nashik, Maharashtra',
        'description': 'Excellent farm land with water source and ready for grape cultivation.',
        'type': 'Agricultural',
        'posted': '5 days ago',
        'image': 'assets/farm_land.jpg',
      },
      {
        'id': 5,
        'title': 'Orchard Land in Nashik',
        'size': '8 acres',
        'price': '₹65,00,000',
        'location': 'Nashik, Maharashtra',
        'description': 'Beautiful orchard land with mature fruit trees and irrigation system.',
        'type': 'Agricultural',
        'posted': '3 days ago',
        'image': 'assets/Orchard_Land.jpg',
      },
      {
        'id': 6,
        'title': 'Riverfront Property',
        'size': '12 acres',
        'price': '₹1,50,00,000',
        'location': 'Kolhapur, Maharashtra',
        'description': 'Scenic riverfront property with water rights and fishing access.',
        'type': 'Agricultural',
        'posted': '1 day ago',
        'image': 'assets/land_4.jpg',
      },
      {
        'id': 7,
        'title': 'Commercial Plot in Nagpur',
        'size': '2 acres',
        'price': '₹2,50,00,000',
        'location': 'Nagpur, Maharashtra',
        'description': 'Prime commercial land on main highway with high visibility.',
        'type': 'Commercial',
        'posted': '1 week ago',
        'image': 'assets/land_5.jpg',
      },
      {
        'id': 8,
        'title': 'Tea Estate',
        'size': '25 acres',
        'price': '₹3,00,00,000',
        'location': 'Munnar, Kerala',
        'description': 'Established tea estate with processing facilities.',
        'type': 'Agricultural',
        'posted': '2 weeks ago',
        'image': 'assets/Tea_Estate.jpg',
      }
    ];

    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.translate(context, 'land_properties'))),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: AppTranslations.translate(context, 'search_hint'),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: properties.length,
              itemBuilder: (context, index) {
                final property = properties[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                            child: Image.network(
                              property['image'],
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Chip(
                              backgroundColor: property['type'] == 'Agricultural'
                                  ? const Color.fromARGB(255, 78, 167, 81)
                                  : property['type'] == 'Residential'
                                  ? Colors.blue
                                  : Colors.orange,
                              label: Text(
                                property['type'],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              property['title'],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.landscape, size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text(property['size']),
                                const SizedBox(width: 16),
                                Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                                const SizedBox(width: 4),
                                Text(property['location']),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              property['description'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  property['price'],
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(255, 71, 138, 74),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PropertyDetailsPage(property: property),
                                      ),
                                    );
                                  },
                                  child: Text(AppTranslations.translate(context, 'view_details')),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${AppTranslations.translate(context, 'posted_on')}: ${property['posted']}',
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}