import 'package:flutter/material.dart';
import '../../app_localizations.dart';

class LandVerificationPage extends StatefulWidget {
  const LandVerificationPage({super.key});

  @override
  State<LandVerificationPage> createState() => _LandVerificationPageState();
}

class _LandVerificationPageState extends State<LandVerificationPage> {
  final _formKey = GlobalKey<FormState>();
  final _surveyNoController = TextEditingController();
  final _groupNoController = TextEditingController();
  final _villageController = TextEditingController();
  final _districtController = TextEditingController();

  Map<String, dynamic>? _landData;
  bool _isLoading = false;
  String? _selectedState;

  Future<Map<String, dynamic>> _fetchLandDetails() async {
    await Future.delayed(const Duration(seconds: 2));

    return {
      'status': 'Verified',
      'owner_name': 'Rajesh Patil',
      'area': '2.5 acres',
      'village': _villageController.text.isNotEmpty
          ? _villageController.text
          : 'Sample Village',
      'district': _districtController.text.isNotEmpty
          ? _districtController.text
          : 'Pune',
      'state': _selectedState ?? 'Maharashtra',
      'land_type': 'Agricultural',
      'encumbrances': 'None',
      'last_updated': DateTime.now().toString(),
    };
  }

  Future<void> _verifyLand() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final data = await _fetchLandDetails();
      setState(() => _landData = data);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.translate(context, 'land_verification'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              AppTranslations.translate(context, 'land_verification_service'),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _surveyNoController,
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'survey_number'),
                          hintText: '12/7',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter survey number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _groupNoController,
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'group_number'),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter group number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _villageController,
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'village_town'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _districtController,
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'district'),
                        ),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'state'),
                        ),
                        value: _selectedState,
                        items: [
                          AppTranslations.translate(context, 'maharashtra'),
                          AppTranslations.translate(context, 'karnataka'),
                          AppTranslations.translate(context, 'gujarat')
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedState = value);
                        },
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _verifyLand,
                          child: _isLoading
                              ? const CircularProgressIndicator()
                              : Text(AppTranslations.translate(context, 'verify_land_details')),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_landData != null) _buildVerificationResult(context),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationResult(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(top: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTranslations.translate(context, 'verification_results'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'owner'),
              _landData!['owner_name'],
            ),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'status'),
              _landData!['status'],
            ),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'land_type'),
              AppTranslations.translate(context, 'agricultural_land'),
            ),
            _buildDetailRow(
              context,
              'Area',
              _landData!['area'],
            ),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'village_town'),
              _landData!['village'],
            ),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'district'),
              _landData!['district'],
            ),
            _buildDetailRow(
              context,
              AppTranslations.translate(context, 'state'),
              _landData!['state'],
            ),
            if (_landData!['encumbrances'] != null)
              _buildDetailRow(
                context,
                'Encumbrances',
                _landData!['encumbrances'],
              ),
            const SizedBox(height: 16),
            Text(
              AppTranslations.translate(context, 'important_note'),
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 8),
            Text(AppTranslations.translate(context, 'note')),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: Text(AppTranslations.translate(context, 'show_interest')),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 8),
          Text(value),
        ],
      ),
    );
  }
}