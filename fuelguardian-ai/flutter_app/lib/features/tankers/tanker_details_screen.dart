import 'package:flutter/material.dart';

class TankerDetailsScreen extends StatelessWidget {
  const TankerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tanker Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            title: Text('T-01'),
            subtitle: Text('Status: En route to Mumbai City Hospital'),
            trailing: Chip(label: Text('ETA 22m')),
          ),
          ListTile(
            title: Text('T-02'),
            subtitle: Text('Status: Loading at Thane Reserve Depot'),
            trailing: Chip(label: Text('ETA 35m')),
          ),
          ListTile(
            title: Text('T-04'),
            subtitle: Text('Status: Breakdown - Sion Corridor'),
            trailing: Chip(label: Text('Maintenance')),
          ),
        ],
      ),
    );
  }
}
