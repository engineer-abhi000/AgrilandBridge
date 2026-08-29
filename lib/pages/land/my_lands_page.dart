import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'edit_land_page.dart';

class MyLandsPage extends StatelessWidget {
  const MyLandsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Lands"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('lands')
            .where('ownerId', isEqualTo: user?.uid)
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {

            return const Center(
              child: Text("No Lands Added Yet"),
            );
          }

          final lands = snapshot.data!.docs;

          return ListView.builder(
            itemCount: lands.length,

            itemBuilder: (context, index) {

              final data =
              lands[index].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  leading: const Icon(
                    Icons.agriculture,
                    color: Colors.green,
                  ),

                  title: Text(
                    data['location'] ?? "Unknown Location",
                  ),

                  subtitle: Text(
                    "₹${data['price']}",
                  ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.blue,
                          ),
                          onPressed: () {

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditLandPage(
                                  docId: lands[index].id,
                                  landData: data,
                                ),
                              ),
                            );
                          },
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () async {
                            // your delete code
                          },
                        ),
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