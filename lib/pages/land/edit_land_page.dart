import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditLandPage extends StatefulWidget {

  final String docId;
  final Map<String, dynamic> landData;

  const EditLandPage({
    super.key,
    required this.docId,
    required this.landData,
  });

  @override
  State<EditLandPage> createState() => _EditLandPageState();
}

class _EditLandPageState extends State<EditLandPage> {

  late TextEditingController locationController;
  late TextEditingController priceController;
  late TextEditingController areaController;
  late TextEditingController soilTypeController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();

    locationController =
        TextEditingController(text: widget.landData['location']);

    priceController =
        TextEditingController(text: widget.landData['price'].toString());

    areaController =
        TextEditingController(text: widget.landData['area']);

    soilTypeController =
        TextEditingController(text: widget.landData['soilType']);

    phoneController =
        TextEditingController(text: widget.landData['phone']);
  }

  Future<void> updateLand() async {

    await FirebaseFirestore.instance
        .collection('lands')
        .doc(widget.docId)
        .update({

      'location': locationController.text,
      'price': int.parse(priceController.text),
      'area': areaController.text,
      'soilType': soilTypeController.text,
      'phone': phoneController.text,
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Land Updated Successfully"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Land"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: ListView(
          children: [

            TextField(
              controller: locationController,
              decoration:
              const InputDecoration(labelText: "Location"),
            ),

            TextField(
              controller: priceController,
              decoration:
              const InputDecoration(labelText: "Price"),
            ),

            TextField(
              controller: areaController,
              decoration:
              const InputDecoration(labelText: "Area"),
            ),

            TextField(
              controller: soilTypeController,
              decoration:
              const InputDecoration(labelText: "Soil Type"),
            ),

            TextField(
              controller: phoneController,
              decoration:
              const InputDecoration(labelText: "Phone"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: updateLand,
              child: const Text("Update Land"),
            ),
          ],
        ),
      ),
    );
  }
}