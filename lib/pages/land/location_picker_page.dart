import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationPickerPage extends StatefulWidget {
  const LocationPickerPage({super.key});

  @override
  State<LocationPickerPage> createState() =>
      _LocationPickerPageState();
}

class _LocationPickerPageState
    extends State<LocationPickerPage> {

  LatLng selectedLocation =
  const LatLng(18.5204, 73.8567);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Land Location"),
      ),

      body: GoogleMap(

        initialCameraPosition: CameraPosition(
          target: selectedLocation,
          zoom: 10,
        ),

        onTap: (LatLng position) {

          setState(() {
            selectedLocation = position;
          });
        },

        markers: {
          Marker(
            markerId: const MarkerId("selected"),
            position: selectedLocation,
          ),
        },
      ),

      floatingActionButton:
      FloatingActionButton.extended(

        onPressed: () {

          Navigator.pop(
            context,
            selectedLocation,
          );
        },

        label: const Text("Confirm"),
        icon: const Icon(Icons.check),
      ),
    );
  }
}