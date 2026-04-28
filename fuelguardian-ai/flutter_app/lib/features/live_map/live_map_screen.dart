import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LiveMapScreen extends StatefulWidget {
  const LiveMapScreen({super.key});

  @override
  State<LiveMapScreen> createState() => _LiveMapScreenState();
}

class _LiveMapScreenState extends State<LiveMapScreen> {
  static const _center = LatLng(19.0760, 72.8777);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Tanker Map')),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(target: _center, zoom: 10),
        markers: {
          const Marker(
            markerId: MarkerId('T-01'),
            position: LatLng(19.0510, 73.0100),
            infoWindow: InfoWindow(title: 'Tanker T-01'),
          ),
          const Marker(
            markerId: MarkerId('Hospital'),
            position: LatLng(18.9750, 72.8258),
            infoWindow: InfoWindow(title: 'Mumbai City Hospital'),
          ),
        },
      ),
    );
  }
}
