import 'package:flutter/material.dart';
import '../models/land_property.dart';
import '../app_localizations.dart';

class PropertyCard extends StatelessWidget {
  final LandProperty property;
  final VoidCallback onTap;

  const PropertyCard({
    super.key,
    required this.property,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
                  property.image,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: const Icon(Icons.landscape, size: 50),
                      ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Chip(
                  backgroundColor: _getTypeColor(property.type),
                  label: Text(
                    property.type,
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
                  property.title,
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
                    Text(property.size),
                    const SizedBox(width: 16),
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(property.location),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  property.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      property.price,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 71, 138, 74),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: onTap,
                      child: Text(AppTranslations.translate(context, 'view_details')),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${AppTranslations.translate(context, 'posted_on')}: ${property.posted}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'agricultural':
        return const Color.fromARGB(255, 78, 167, 81);
      case 'residential':
        return Colors.blue;
      case 'commercial':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}