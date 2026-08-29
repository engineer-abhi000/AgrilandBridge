import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class AddLandPage extends StatefulWidget {
  const AddLandPage({super.key});

  @override
  State<AddLandPage> createState() => _AddLandPageState();
}

class _AddLandPageState extends State<AddLandPage> {

  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  final TextEditingController locationController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final TextEditingController soilTypeController =
  TextEditingController();

  final TextEditingController phoneController =
  TextEditingController();

  String soilType = "Clay";

  bool road = false;
  bool water = false;
  bool electricity = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Land")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: "Location"),
            ),

            TextField(
              controller: areaController,
              decoration: const InputDecoration(labelText: "Area (Acres)"),
            ),

            DropdownButtonFormField(
              value: soilType,
              items: ["Clay","Sandy","Loam","Black","Red"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  soilType = val!;
                });
              },
              decoration: const InputDecoration(labelText: "Soil Type"),
            ),

            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: "Price"),
            ),

            SwitchListTile(
              title: const Text("Road Access"),
              value: road,
              onChanged: (val) => setState(() => road = val),
            ),

            SwitchListTile(
              title: const Text("Water Available"),
              value: water,
              onChanged: (val) => setState(() => water = val),
            ),

            SwitchListTile(
              title: const Text("Electricity"),
              value: electricity,
              onChanged: (val) => setState(() => electricity = val),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: addLand,
              child: const Text("Submit"),
            ),

            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Select Land Image"),
            ),

            const SizedBox(height: 10),

            _selectedImage != null
                ? Image.file(
              _selectedImage!,
              height: 200,
            )
                : const Text("No image selected"),

          ],
        ),
      ),
    );
    Scaffold(
      appBar: AppBar(
        title: const Text("Add Land"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: locationController,
              decoration: const InputDecoration(
                labelText: "Location",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Price",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: areaController,
              decoration: const InputDecoration(
                labelText: "Area (Acres)",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: soilTypeController,
              decoration: const InputDecoration(
                labelText: "Soil Type",
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Contact Number",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveLand,
              child: const Text("Add Land"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> pickImage() async {

    final pickedFile =
    await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {

      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  // 👉 Step 2 will come here
  void addLand() async {
    User? user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection("lands").add({
      "ownerId": user!.uid,
      "location": locationController.text,
      "area": areaController.text,
      "soilType": soilType,
      "price": priceController.text,
      "road": road,
      "water": water,
      "electricity": electricity,
      "createdAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Land Added Successfully")));

    Navigator.pop(context);
  }

  Future<void> saveLand() async {

    await FirebaseFirestore.instance
        .collection('lands')
        .add({

      'location': locationController.text,
      'price': int.parse(priceController.text),
      'area': areaController.text,
      'soilType': soilTypeController.text,
      'phone': phoneController.text,

      // Temporary coordinates
      'latitude': 18.5204,
      'longitude': 73.8567,

      'createdAt': Timestamp.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Land Added Successfully"),
      ),
    );

    Navigator.pop(context);
  }
}