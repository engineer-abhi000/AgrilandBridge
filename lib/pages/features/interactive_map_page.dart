import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../land/land_details_page.dart';

class InteractiveMapPage extends StatefulWidget {
  const InteractiveMapPage({super.key});

  @override
  State<InteractiveMapPage> createState() => _InteractiveMapPageState();
}

class _InteractiveMapPageState extends State<InteractiveMapPage> {

  late GoogleMapController mapController;

  final LatLng _center = const LatLng(18.5204, 73.8567);

  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    loadMarkers();
  }

  Future<void> loadMarkers() async {

    final snapshot =
    await FirebaseFirestore.instance.collection("lands").get();

    Set<Marker> loadedMarkers = {};

    for (var doc in snapshot.docs) {

      final data = doc.data();

      loadedMarkers.add(
        Marker(
          markerId: MarkerId(doc.id),

          position: LatLng(
            data['latitude'],
            data['longitude'],
          ),

          infoWindow: InfoWindow(
            title: data['location'],
            snippet: "₹${data['price']}",
          ),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LandDetailsPage(
                  location: data['location'],
                  price: data['price'],
                ),
              ),
            );
          },
        ),
      );
    }

    setState(() {
      markers = loadedMarkers;
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Interactive Map"),
      ),

      body: GoogleMap(
        onMapCreated: _onMapCreated,

        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 10.0,
        ),

        markers: markers,

        myLocationEnabled: false,
        myLocationButtonEnabled: false,
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/addLand');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}