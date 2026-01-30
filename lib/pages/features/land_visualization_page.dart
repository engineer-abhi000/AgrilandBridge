import 'dart:math';
import 'package:flutter/material.dart';
import '../../app_localizations.dart';

class LandVisualizationPage extends StatefulWidget {
  const LandVisualizationPage({super.key});

  @override
  State<LandVisualizationPage> createState() => _LandVisualizationPageState();
}

class _LandVisualizationPageState extends State<LandVisualizationPage> {
  bool _isLoading = false;
  String? _parcelNumber;
  String? _groupNumber;
  String? _landDetails;
  List<Offset> _polygonPoints = [];

  final Map<String, Map<String, dynamic>> _sampleLandRecords = {
    '12/7-1': {
      'details': '''
Owner: Rajesh Patil
Area: 2.5 acres
Type: Agricultural
Status: Verified
Last Survey: 2023-05-15'''
    },
    '15/3-2': {
      'details': '''
Owner: Priya Sharma
Area: 3.8 acres
Type: Residential
Status: Verified
Last Survey: 2023-03-20'''
    },
    '8/9-1': {
      'details': '''
Owner: Amit Singh
Area: 5.2 acres
Type: Commercial
Status: Pending Verification
Last Survey: 2023-01-10'''
    }
  };

  Future<void> _searchLand(String parcelNumber, String groupNumber) async {
    setState(() {
      _isLoading = true;
      _parcelNumber = parcelNumber;
      _groupNumber = groupNumber;
    });

    await Future.delayed(const Duration(seconds: 1));

    final landKey = '$parcelNumber-${groupNumber.isEmpty ? '1' : groupNumber}';

    if (_sampleLandRecords.containsKey(landKey)) {
      final landData = _sampleLandRecords[landKey]!;
      setState(() {
        _landDetails = landData['details'] as String;
        _polygonPoints = _generateRandomPolygon();
      });
    } else {
      final random = Random(landKey.hashCode);
      setState(() {
        _landDetails = '''
Owner: ${['Rajesh Patil', 'Priya Sharma', 'Amit Singh'][random.nextInt(3)]}
Area: ${[1.5, 2.0, 3.2, 4.5, 5.0][random.nextInt(5)]} acres
Type: ${['Agricultural', 'Residential', 'Commercial'][random.nextInt(3)]}
Status: ${['Verified', 'Pending Verification'][random.nextInt(2)]}
Last Survey: ${DateTime.now().subtract(Duration(days: random.nextInt(365))).toString().substring(0, 10)}''';
        _polygonPoints = _generateRandomPolygon();
      });
    }

    setState(() => _isLoading = false);
  }

  List<Offset> _generateRandomPolygon() {
    final random = Random();
    final points = <Offset>[];
    const centerX = 150.0;
    const centerY = 150.0;
    const radius = 80.0;
    const numPoints = 6;

    for (int i = 0; i < numPoints; i++) {
      final angle = 2 * pi * i / numPoints;
      final pointRadius = radius * (0.7 + random.nextDouble() * 0.6);
      points.add(Offset(
        centerX + pointRadius * cos(angle),
        centerY + pointRadius * sin(angle),
      ));
    }
    return points;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Land Visualization'),
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Find Your Land',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Parcel Number (e.g. 12/7)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => _parcelNumber = value,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Group Number (optional)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => _groupNumber = value,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (_parcelNumber?.isNotEmpty ?? false) {
                        _searchLand(_parcelNumber!, _groupNumber ?? '');
                      }
                    },
                    child: const Text('Search Land'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _polygonPoints.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.map_outlined, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text(
                        'Enter parcel number to view your land',
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Example: Try "12/7" with group "1"',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
                    : Center(
                  child: CustomPaint(
                    size: const Size(300, 300),
                    painter: PolygonPainter(points: _polygonPoints),
                  ),
                ),
                if (_landDetails != null)
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(12),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Parcel: $_parcelNumber',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            if (_groupNumber?.isNotEmpty ?? false)
                              Text('Group: $_groupNumber'),
                            const Divider(height: 16, thickness: 1),
                            ..._landDetails!.split('\n').map((line) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                line,
                                style: const TextStyle(fontSize: 14),
                              ),
                            )).toList(),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                ),
                                child: const Text(
                                  'Show Interest',
                                  style: TextStyle(fontSize: 14),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PolygonPainter extends CustomPainter {
  final List<Offset> points;

  PolygonPainter({required this.points});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green.withOpacity(0.5)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    if (points.isNotEmpty) {
      path.moveTo(points[0].dx, points[0].dy);
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      path.close();
    }

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}