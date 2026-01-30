import 'package:flutter/material.dart';
import '../app_localizations.dart';

class LandSearchForm extends StatefulWidget {
  final Function(String, String) onSearch;

  const LandSearchForm({required this.onSearch, super.key});

  @override
  State<LandSearchForm> createState() => _LandSearchFormState();
}

class _LandSearchFormState extends State<LandSearchForm> {
  final _formKey = GlobalKey<FormState>();
  final _parcelController = TextEditingController();
  final _groupController = TextEditingController();

  @override
  void dispose() {
    _parcelController.dispose();
    _groupController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppTranslations.translate(context, 'search_by_parcel'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _parcelController,
                decoration: InputDecoration(
                  labelText: AppTranslations.translate(context, 'parcel_number'),
                  hintText: '12/7',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter parcel number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _groupController,
                decoration: InputDecoration(
                  labelText: AppTranslations.translate(context, 'group_number'),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      widget.onSearch(
                        _parcelController.text,
                        _groupController.text,
                      );
                    }
                  },
                  child: Text(AppTranslations.translate(context, 'search')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}