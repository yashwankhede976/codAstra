import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/kpi_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FuelGuardian Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: const [
              SizedBox(width: 220, child: KpiCard(title: 'Stockouts Prevented', value: '6', hint: '+100% vs baseline')),
              SizedBox(width: 220, child: KpiCard(title: 'Delay Reduction', value: '31 min', hint: 'Monsoon scenario')),
              SizedBox(width: 220, child: KpiCard(title: 'Route Efficiency', value: '+18%', hint: 'AI rerouting')),
              SizedBox(width: 220, child: KpiCard(title: 'Network Health', value: '92/100', hint: 'Stable')),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Demo Map', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'This app uses a free OpenStreetMap demo layer. Tap below to open the live tanker map.',
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => context.go('/map'),
                    icon: const Icon(Icons.map_outlined),
                    label: const Text('Open Live Map'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Multi-Agent AI', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'Multiple AI agents each handle one job: sensing disruption, checking stock, optimizing tanker routes, prioritizing hospitals, and simulating future outcomes. The master orchestrator combines their results.',
                  ),
                  const SizedBox(height: 12),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _AgentChip(label: 'Signal Intelligence'),
                      _AgentChip(label: 'Inventory Guardian'),
                      _AgentChip(label: 'Dispatch Optimizer'),
                      _AgentChip(label: 'Critical Infrastructure'),
                      _AgentChip(label: 'Digital Twin'),
                      _AgentChip(label: 'Master Orchestrator'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Crisis Mode: ACTIVE'),
                  SizedBox(height: 8),
                  Text('Hospital and airport lanes prioritized by Critical Infrastructure Agent.'),
                  Text('Dispatch Optimizer reassigned T-01 and T-02 after T-04 breakdown.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AgentChip extends StatelessWidget {
  const _AgentChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      avatar: const Icon(Icons.smart_toy_outlined, size: 18),
    );
  }
}
