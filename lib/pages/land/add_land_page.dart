import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddLandPage extends StatefulWidget {
  const AddLandPage({super.key});

  @override
  State<AddLandPage> createState() => _AddLandPageState();
}

class _AddLandPageState extends State<AddLandPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController locationController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  double? selectedLatitude;
  double? selectedLongitude;

  String soilType = "Clay";

  bool roadAccess = false;
  bool water = false;
  bool electricity = false;

  bool isLoading = false;

  Future<void> saveLand() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      setState(() => isLoading = true);

      User? user = FirebaseAuth.instance.currentUser;

      await FirebaseFirestore.instance.collection("lands").add({
        "ownerId": user!.uid,
        "location": locationController.text.trim(),
        "area": double.parse(areaController.text.trim()),
        "soilType": soilType,
        "price": double.parse(priceController.text.trim()),
        "roadAccess": roadAccess,
        "water": water,
        "electricity": electricity,
        "description": descriptionController.text.trim(),
        "createdAt": FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Land Added Successfully")),
      );

      Navigator.pop(context);

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Land")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              /// Location
              TextFormField(
                controller: locationController,
                decoration: const InputDecoration(
                  labelText: "Location",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value!.isEmpty ? "Enter location" : null,
              ),
              const SizedBox(height: 16),

              /// Area
              TextFormField(
                controller: areaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Area (in acres)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value!.isEmpty ? "Enter area" : null,
              ),
              const SizedBox(height: 16),

              /// Soil Type Dropdown
              DropdownButtonFormField(
                value: soilType,
                items: ["Clay", "Sandy", "Loam", "Black", "Red"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    soilType = value.toString();
                  });
                },
                decoration: const InputDecoration(
                  labelText: "Soil Type",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              /// Price
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Price (₹)",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value!.isEmpty ? "Enter price" : null,
              ),
              const SizedBox(height: 16),

              /// Switches
              SwitchListTile(
                title: const Text("Road Access"),
                value: roadAccess,
                onChanged: (value) {
                  setState(() {
                    roadAccess = value;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Water Available"),
                value: water,
                onChanged: (value) {
                  setState(() {
                    water = value;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Electricity Available"),
                value: electricity,
                onChanged: (value) {
                  setState(() {
                    electricity = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              /// Description
              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              /// Submit Button
              ElevatedButton(
                onPressed: isLoading ? null : saveLand,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Submit"),

              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.map),
                label: const Text("Select Location"),
                onPressed: () async {

                  final result =
                  await Navigator.pushNamed(
                    context,
                    '/locationPicker',
                  );

                  if (result != null) {

                    LatLng location = result as LatLng;

                    setState(() {

                      selectedLatitude =
                          location.latitude;

                      selectedLongitude =
                          location.longitude;
                    });
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}