import 'package:flutter/material.dart';
import '../../app_localizations.dart';

class SellerFormPage extends StatefulWidget {
  const SellerFormPage({super.key});

  @override
  State<SellerFormPage> createState() => _SellerFormPageState();
}

class _SellerFormPageState extends State<SellerFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _contactController = TextEditingController();
  final _addressController = TextEditingController();
  final _landTitleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _areaController = TextEditingController();
  final _villageController = TextEditingController();
  final _exactAddressController = TextEditingController();
  final _pinCodeController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _surveyNumberController = TextEditingController();
  final _groupNumberController = TextEditingController();
  final _expectedPriceController = TextEditingController();
  final _pricePerUnitController = TextEditingController();
  final _youtubeLinkController = TextEditingController();

  String? _selectedLandType;
  String? _selectedState;
  String? _selectedDistrict;
  String? _selectedTaluka;
  String? _selectedOwnershipType;

  List<String> _uploadedImages = [];
  String? _ownershipDocPath;
  String? _encumbranceCertPath;
  String? _videoPath;

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _addressController.dispose();
    _landTitleController.dispose();
    _descriptionController.dispose();
    _areaController.dispose();
    _villageController.dispose();
    _exactAddressController.dispose();
    _pinCodeController.dispose();
    _ownerNameController.dispose();
    _surveyNumberController.dispose();
    _groupNumberController.dispose();
    _expectedPriceController.dispose();
    _pricePerUnitController.dispose();
    _youtubeLinkController.dispose();
    super.dispose();
  }

  final List<String> _landTypes = [
    'Agricultural',
    'Residential',
    'Commercial',
    'Industrial',
    'Farm Land'
  ];

  final Map<String, List<String>> _stateDistricts = {
    'Maharashtra': ['Pune', 'Mumbai', 'Nagpur', 'Nashik', 'Kolhapur'],
    'Karnataka': ['Bangalore', 'Mysore', 'Hubli', 'Mangalore'],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot']
  };

  final Map<String, List<String>> _districtTalukas = {
    'Pune': ['Haveli', 'Mulshi', 'Pune City', 'Baramati'],
    'Mumbai': ['Mumbai City', 'Mumbai Suburban'],
    'Nagpur': ['Nagpur City', 'Katol', 'Narkhed'],
    'Nashik': ['Nashik City', 'Malegaon', 'Sinnar']
  };

  Future<void> _pickImage() async {
    setState(() {
      _uploadedImages.add('assets/land_${_uploadedImages.length + 1}.jpg');
    });
  }

  Future<void> _pickDocument() async {
    setState(() {
      _ownershipDocPath = 'path/to/ownership_doc.pdf';
    });
  }

  Future<void> _pickEncumbranceCert() async {
    setState(() {
      _encumbranceCertPath = 'path/to/encumbrance_cert.pdf';
    });
  }

  Future<void> _pickVideo() async {
    setState(() {
      _videoPath = 'path/to/video.mp4';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppTranslations.translate(context, 'seller_form_title'))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionHeader('Basic Information'),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: 'Contact Number',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter contact number';
                  }
                  if (value.length < 10) {
                    return 'Please enter valid contact number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Correspondence Address',
                  prefixIcon: Icon(Icons.location_on),
                ),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
              ),

              _buildSectionHeader('Land Details'),
              TextFormField(
                controller: _landTitleController,
                decoration: const InputDecoration(
                  labelText: 'Land Title',
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter land title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Land Type',
                  prefixIcon: Icon(Icons.landscape),
                ),
                value: _selectedLandType,
                items: _landTypes.map((String value) {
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
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _areaController,
                decoration: const InputDecoration(
                  labelText: 'Total Area (in acres)',
                  prefixIcon: Icon(Icons.square_foot),
                ),
                keyboardType: TextInputType.number,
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

              _buildSectionHeader('Location Details'),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'State',
                  prefixIcon: Icon(Icons.map),
                ),
                value: _selectedState,
                items: _stateDistricts.keys.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedState = value;
                    _selectedDistrict = null;
                    _selectedTaluka = null;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select state';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'District',
                  prefixIcon: Icon(Icons.location_city),
                ),
                value: _selectedDistrict,
                items: _selectedState != null
                    ? _stateDistricts[_selectedState]!.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList()
                    : null,
                onChanged: (value) {
                  setState(() {
                    _selectedDistrict = value;
                    _selectedTaluka = null;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select district';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Taluka/Tehsil',
                  prefixIcon: Icon(Icons.place),
                ),
                value: _selectedTaluka,
                items: _selectedDistrict != null && _districtTalukas.containsKey(_selectedDistrict)
                    ? _districtTalukas[_selectedDistrict]!.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList()
                    : null,
                onChanged: (value) {
                  setState(() => _selectedTaluka = value);
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select taluka/tehsil';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _villageController,
                decoration: const InputDecoration(
                  labelText: 'Village/City',
                  prefixIcon: Icon(Icons.location_city),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter village/city';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _exactAddressController,
                decoration: const InputDecoration(
                  labelText: 'Exact Address',
                  prefixIcon: Icon(Icons.home),
                ),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter exact address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pinCodeController,
                decoration: const InputDecoration(
                  labelText: 'PIN/ZIP Code',
                  prefixIcon: Icon(Icons.markunread_mailbox),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter PIN/ZIP code';
                  }
                  if (value.length != 6) {
                    return 'Please enter valid 6-digit PIN code';
                  }
                  return null;
                },
              ),

              _buildSectionHeader('Ownership & Legal Details'),
              TextFormField(
                controller: _ownerNameController,
                decoration: const InputDecoration(
                  labelText: 'Land Owner Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter owner name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Ownership Type',
                  prefixIcon: Icon(Icons.people),
                ),
                value: _selectedOwnershipType,
                items: ['Individual', 'Joint Owner', 'Inherited', 'Company'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedOwnershipType = value);
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select ownership type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _surveyNumberController,
                decoration: const InputDecoration(
                  labelText: 'Survey/Plot Number',
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter survey/plot number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _groupNumberController,
                decoration: const InputDecoration(
                  labelText: 'Group Number/Gat Number',
                  prefixIcon: Icon(Icons.format_list_numbered),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter group/gat number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              _buildFileUploadField(
                label: 'Ownership Document',
                value: _ownershipDocPath,
                onPressed: _pickDocument,
                icon: Icons.upload_file,
              ),
              const SizedBox(height: 16),
              _buildFileUploadField(
                label: 'Encumbrance Certificate',
                value: _encumbranceCertPath,
                onPressed: _pickEncumbranceCert,
                icon: Icons.verified_user,
              ),

              _buildSectionHeader('Pricing Details'),
              TextFormField(
                controller: _expectedPriceController,
                decoration: const InputDecoration(
                  labelText: 'Expected Price (₹)',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter expected price';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter valid amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pricePerUnitController,
                decoration: const InputDecoration(
                  labelText: 'Price Per Unit (₹/acre)',
                  prefixIcon: Icon(Icons.money),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter price per unit';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter valid amount';
                  }
                  return null;
                },
              ),

              _buildSectionHeader('Photos and Media'),
              Text(
                'Upload Land Photos (Max 5)',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._uploadedImages.map((image) => Chip(
                    label: Text('Image ${_uploadedImages.indexOf(image) + 1}'),
                    onDeleted: () {
                      setState(() {
                        _uploadedImages.remove(image);
                      });
                    },
                  )),
                  if (_uploadedImages.length < 5)
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: const Text('Add Photo'),
                      onPressed: _pickImage,
                    ),
                ],
              ),
              const SizedBox(height: 16),
              _buildFileUploadField(
                label: 'Upload Video Tour (Optional)',
                value: _videoPath,
                onPressed: _pickVideo,
                icon: Icons.videocam,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _youtubeLinkController,
                decoration: const InputDecoration(
                  labelText: 'Or enter YouTube link (Optional)',
                  prefixIcon: Icon(Icons.link),
                ),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(context, '/home');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Submit Land Details'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildFileUploadField({
    required String label,
    required String? value,
    required VoidCallback onPressed,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            side: BorderSide(color: Theme.of(context).primaryColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20),
              const SizedBox(width: 8),
              Text(value != null ? 'File Selected' : 'Select File'),
            ],
          ),
        ),
        if (value != null) ...[
          const SizedBox(height: 8),
          Text(
            value.split('/').last,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ],
    );
  }
}