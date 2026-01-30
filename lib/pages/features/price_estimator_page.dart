import 'package:flutter/material.dart';
import '../../app_localizations.dart';

class PriceEstimatorPage extends StatefulWidget {
  const PriceEstimatorPage({super.key});

  @override
  State<PriceEstimatorPage> createState() => _PriceEstimatorPageState();
}

class _PriceEstimatorPageState extends State<PriceEstimatorPage> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedLandType;
  String? _selectedLocation;
  double _area = 1;
  RangeValues _priceRange = const RangeValues(1000000, 10000000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.translate(context, 'price_estimator'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              AppTranslations.translate(context, 'land_price_estimation'),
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
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'land_type'),
                        ),
                        value: _selectedLandType,
                        items: [
                          AppTranslations.translate(context, 'agricultural_land'),
                          AppTranslations.translate(context, 'residential_plot'),
                          AppTranslations.translate(context, 'commercial_land'),
                          AppTranslations.translate(context, 'farm_land'),
                          AppTranslations.translate(context, 'industrial_plot'),
                        ].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedLandType = value);
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select land type';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'area'),
                          suffixText: AppTranslations.translate(context, 'per_acre'),
                        ),
                        keyboardType: TextInputType.number,
                        initialValue: _area.toString(),
                        onChanged: (value) {
                          setState(() {
                            _area = double.tryParse(value) ?? 1;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter area';
                          }
                          if (double.tryParse(value) == null) {
                            return 'Please enter valid number';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: AppTranslations.translate(context, 'location'),
                        ),
                        value: _selectedLocation,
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
                          setState(() => _selectedLocation = value);
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select location';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppTranslations.translate(context, 'price_range'),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      RangeSlider(
                        values: _priceRange,
                        min: 100000,
                        max: 50000000,
                        divisions: 49,
                        labels: RangeLabels(
                          '₹${_priceRange.start.round()}',
                          '₹${_priceRange.end.round()}',
                        ),
                        onChanged: (RangeValues values) {
                          setState(() => _priceRange = values);
                        },
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final estimatedPrice = _calculateEstimatedPrice();
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text(AppTranslations.translate(context, 'estimated_price')),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '₹${estimatedPrice.toStringAsFixed(2)}',
                                      style: const TextStyle(fontSize: 24, color: Color.fromARGB(255, 88, 174, 91)),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      '${AppTranslations.translate(context, 'average_price')}: ₹${(_priceRange.start + _priceRange.end) / 2 / _area} ${AppTranslations.translate(context, 'per_acre')}',
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                        child: Text(AppTranslations.translate(context, 'estimate_price')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppTranslations.translate(context, 'recent_market_trends'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text('Market trends data would be displayed here...'),
          ],
        ),
      ),
    );
  }

  double _calculateEstimatedPrice() {
    double basePrice = (_priceRange.start + _priceRange.end) / 2;
    return basePrice * _area;
  }
}