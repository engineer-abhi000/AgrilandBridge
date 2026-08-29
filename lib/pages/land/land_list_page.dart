import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LandListPage extends StatelessWidget {
  const LandListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Land Properties")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("lands").snapshots(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No lands available"));
          }

          var lands = snapshot.data!.docs;

          return ListView.builder(
            itemCount: lands.length,
            itemBuilder: (context, index) {

              var land = lands[index];

              return Card(
                margin: const EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(land["location"]),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Area: ${land["area"]} acres"),
                      Text("Soil: ${land["soilType"]}"),
                      Text("Price: ₹${land["price"]}"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}