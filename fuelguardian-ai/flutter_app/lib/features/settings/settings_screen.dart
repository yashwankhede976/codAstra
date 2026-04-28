import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          SwitchListTile(
            value: true,
            onChanged: null,
            title: Text('Autonomous Recovery'),
            subtitle: Text('Allow AI to execute dispatch changes automatically'),
          ),
          SwitchListTile(
            value: true,
            onChanged: null,
            title: Text('Critical Mode Push Notifications'),
          ),
          ListTile(
            title: Text('Environment'),
            subtitle: Text('Hackathon Demo'),
          ),
        ],
      ),
    );
  }
}
