import 'package:flutter/material.dart';

class LandDetailsPage extends StatelessWidget {
  final String location;
  final int price;

  const LandDetailsPage({
    super.key,
    required this.location,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Land Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Card(
              elevation: 4,
              child: Container(
                height: 200,
                width: double.infinity,
                child: const Center(
                  child: Icon(
                    Icons.landscape,
                    size: 80,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              location,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Price: ₹$price",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Agricultural land available for sale.",
              style: TextStyle(fontSize: 16),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Contact Seller"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}