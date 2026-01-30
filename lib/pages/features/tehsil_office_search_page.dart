import 'package:flutter/material.dart';
import '../../app_localizations.dart';

class TehsilOfficeSearchPage extends StatefulWidget {
  const TehsilOfficeSearchPage({super.key});

  @override
  State<TehsilOfficeSearchPage> createState() => _TehsilOfficeSearchPageState();
}

class _TehsilOfficeSearchPageState extends State<TehsilOfficeSearchPage> {
  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedTaluka;
  String? _selectedVillage;
  bool _isLoading = false;
  List<Map<String, dynamic>> _offices = [];

  final Map<String, List<String>> _stateDistricts = {
    'Maharashtra': ['Sambhaji Nagar (Aurangabad)', 'Pune', 'Mumbai', 'Nagpur'],
    'Karnataka': ['Bangalore', 'Mysore'],
    'Gujarat': ['Ahmedabad', 'Surat']
  };

  final Map<String, List<String>> _districtTalukas = {
    'Sambhaji Nagar (Aurangabad)': ['Aurangabad', 'Kannad', 'Sillod', 'Vaijapur', 'Gangapur', 'Phulambri', 'Paithan'],
    'Pune': ['Haveli', 'Mulshi', 'Baramati'],
    'Mumbai': ['Mumbai City', 'Mumbai Suburban'],
  };

  final Map<String, List<String>> _talukaVillages = {
    'Aurangabad': ['Khedgaon', 'Waluj', 'Chikalthana', 'Padegaon'],
    'Kannad': ['Kannad', 'Pisadevi', 'Sakur'],
    'Sillod': ['Sillod', 'Babhulgaon', 'Nandgaon'],
  };

  final Map<String, Map<String, dynamic>> _villageTehsilOffices = {
    'Khedgaon': {
      'name': 'Aurangabad Tehsil Office',
      'address': 'Near Gram Panchayat, Khedgaon, Aurangabad, Maharashtra 431001',
      'contact': '0240-2465321',
      'lat': 19.9010,
      'lng': 75.3207,
      'hours': '9:00 AM - 5:00 PM (Mon-Fri)',
    },
    'Waluj': {
      'name': 'Aurangabad Tehsil Office - Waluj Branch',
      'address': 'MIDC Area, Waluj, Aurangabad, Maharashtra 431136',
      'contact': '0240-2578901',
      'lat': 19.8576,
      'lng': 75.3528,
      'hours': '10:00 AM - 4:00 PM (Mon-Fri)',
    },
    'Kannad': {
      'name': 'Kannad Tehsil Office',
      'address': 'Main Road, Kannad, Aurangabad, Maharashtra 431103',
      'contact': '0240-2456789',
      'lat': 20.2568,
      'lng': 75.2105,
      'hours': '9:00 AM - 5:00 PM (Mon-Fri)',
    },
    'Sillod': {
      'name': 'Sillod Tehsil Office',
      'address': 'Tehsil Road, Sillod, Aurangabad, Maharashtra 431112',
      'contact': '0240-2456123',
      'lat': 20.3030,
      'lng': 75.6526,
      'hours': '9:00 AM - 5:00 PM (Mon-Fri)',
    },
  };

  Future<void> _searchTehsilOffice() async {
    if (_selectedVillage == null) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    if (_villageTehsilOffices.containsKey(_selectedVillage)) {
      final office = _villageTehsilOffices[_selectedVillage]!;
      setState(() {
        _offices = [office];
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No Tehsil office found for $_selectedVillage')),
      );
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Tehsil Office')),
      body: Column(
        children: [
          // Search Form
          Card(
            margin: const EdgeInsets.all(16),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Text(
                    'Find Tehsil Office',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'State',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedState,
                    items: _stateDistricts.keys.map((state) {
                      return DropdownMenuItem(
                        value: state,
                        child: Text(state),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedState = value;
                        _selectedDistrict = null;
                        _selectedTaluka = null;
                        _selectedVillage = null;
                        _offices.clear();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'District',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedDistrict,
                    items: _selectedState != null
                        ? _stateDistricts[_selectedState]!.map((district) {
                      return DropdownMenuItem(
                        value: district,
                        child: Text(district),
                      );
                    }).toList()
                        : null,
                    onChanged: (value) {
                      setState(() {
                        _selectedDistrict = value;
                        _selectedTaluka = null;
                        _selectedVillage = null;
                        _offices.clear();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Taluka',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedTaluka,
                    items: _selectedDistrict != null &&
                        _districtTalukas.containsKey(_selectedDistrict)
                        ? _districtTalukas[_selectedDistrict]!.map((taluka) {
                      return DropdownMenuItem(
                        value: taluka,
                        child: Text(taluka),
                      );
                    }).toList()
                        : null,
                    onChanged: (value) {
                      setState(() {
                        _selectedTaluka = value;
                        _selectedVillage = null;
                        _offices.clear();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Village',
                      border: OutlineInputBorder(),
                    ),
                    value: _selectedVillage,
                    items: _selectedTaluka != null &&
                        _talukaVillages.containsKey(_selectedTaluka)
                        ? _talukaVillages[_selectedTaluka]!.map((village) {
                      return DropdownMenuItem(
                        value: village,
                        child: Text(village),
                      );
                    }).toList()
                        : null,
                    onChanged: (value) => setState(() => _selectedVillage = value),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _isLoading || _selectedVillage == null
                        ? null
                        : _searchTehsilOffice,
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Search Tehsil Office'),
                  ),
                ],
              ),
            ),
          ),

          // Results
          Expanded(
            child: _offices.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_on, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Select a village to find Tehsil Office',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: _offices.length,
              itemBuilder: (context, index) {
                final office = _offices[index];
                return Card(
                  margin: const EdgeInsets.all(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          office['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildInfoRow(Icons.location_on, office['address']),
                        _buildInfoRow(Icons.phone, 'Contact: ${office['contact']}'),
                        _buildInfoRow(Icons.access_time, 'Hours: ${office['hours']}'),
                        const SizedBox(height: 16),
                        _buildMapPreview(office['lat'], office['lng'], office['name']),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPreview(double lat, double lng, String name) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue[200]!),
      ),
      child: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.map, size: 40, color: Colors.blue),
                const SizedBox(height: 8),
                Text(
                  'Location: $lat, $lng',
                  style: const TextStyle(fontSize: 12, color: Colors.blue),
                ),
                Text(
                  name,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'MAP VIEW',
                style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}