import 'package:flutter/material.dart';

class SimulationLabScreen extends StatelessWidget {
  const SimulationLabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulation Lab')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('What-if Scenario Engine', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Monsoon + Highway Block + Tanker Breakdown +35% demand spike.'),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {},
              child: const Text('Run Digital Twin Simulation'),
            ),
            const SizedBox(height: 12),
            const Text('Result: 6 potential stockouts avoided with autonomous rerouting.'),
          ],
        ),
      ),
    );
  }
}
