import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  void selectRole(BuildContext context, String role) async {
    User? user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .update({"role": role});

    Navigator.pushReplacementNamed(context, "/home");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Role")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => selectRole(context, "buyer"),
              child: const Text("I am Buyer"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => selectRole(context, "seller"),
              child: const Text("I am Seller"),
            ),
          ],
        ),
      ),
    );
  }
}