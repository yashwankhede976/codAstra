import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/services/api_service.dart';

class SimulationLabScreen extends ConsumerStatefulWidget {
  const SimulationLabScreen({super.key});

  @override
  ConsumerState<SimulationLabScreen> createState() =>
      _SimulationLabScreenState();
}

class _SimulationLabScreenState extends ConsumerState<SimulationLabScreen> {
  int _minutesAhead = 240;
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _simulation;

  @override
  void initState() {
    super.initState();
    _runSimulation();
  }

  Future<void> _runSimulation() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final api = ref.read(apiServiceProvider);
      final result = await api.runSimulation(minutesAhead: _minutesAhead);
      if (!mounted) return;
      setState(() {
        _simulation = result;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Unable to run simulation. Check backend on port 8000.';
      });
    } finally {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final result =
        Map<String, dynamic>.from(_simulation?['result'] as Map? ?? {});
    final projectedStations = List<Map<String, dynamic>>.from(
      (result['projected_stations'] as List? ?? const [])
          .map((item) => Map<String, dynamic>.from(item as Map)),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulation Lab'),
        backgroundColor: const Color(0xFF0B6E4F),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF0F8F4), Color(0xFFFFFFFF)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF10233D),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What-if Scenario Engine',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Run the digital twin against a monsoon disruption and see how the network responds before dispatch decisions go live.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.82),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Scenario',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _simulation?['scenario']?.toString() ??
                              'Mumbai monsoon disruption',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Monsoon + blocked corridor + tanker disruption + critical-site priority handling.',
                          style: TextStyle(color: Colors.white70, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFE3EBE7)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Simulation controls',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Adjust the time horizon, then run the backend simulation and inspect the projected station outcomes.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5F6F67),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Time horizon: ${_minutesAhead ~/ 60}h ${_minutesAhead % 60}m',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE9F6EF),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'Backend linked',
                          style: TextStyle(
                            color: Color(0xFF0B6E4F),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _minutesAhead.toDouble(),
                    min: 60,
                    max: 480,
                    divisions: 7,
                    label: '$_minutesAhead min',
                    onChanged: _isLoading
                        ? null
                        : (value) {
                            setState(() {
                              _minutesAhead = value.round();
                            });
                          },
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _isLoading ? null : _runSimulation,
                          icon: _isLoading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.auto_graph_outlined),
                          label: Text(
                            _isLoading
                                ? 'Running simulation...'
                                : 'Run Digital Twin Simulation',
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF0B6E4F),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF1F0),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        _error!,
                        style: const TextStyle(
                          color: Color(0xFF9F2D20),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            if (_simulation != null && _error == null) ...[
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _MetricTile(
                    title: 'Stockouts Prevented',
                    value: '${result['stockouts_prevented'] ?? 0}',
                    accent: const Color(0xFF0B6E4F),
                  ),
                  _MetricTile(
                    title: 'Delay Reduced',
                    value: '${result['delay_minutes_reduced'] ?? 0} min',
                    accent: const Color(0xFF1B7DBF),
                  ),
                  _MetricTile(
                    title: 'Network Health',
                    value: '${result['network_health_score'] ?? 0}',
                    accent: const Color(0xFFF2994A),
                  ),
                  _MetricTile(
                    title: 'Recovery Time',
                    value: '${result['recovery_time_minutes'] ?? 0} min',
                    accent: const Color(0xFF7C4DFF),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFE3EBE7)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Simulation summary',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      result['what_if_summary']?.toString() ??
                          'No summary returned.',
                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Color(0xFF2F4339),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Projected station outcomes',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...projectedStations.map(
                      (station) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _ProjectedStationCard(station: station),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.title,
    required this.value,
    required this.accent,
  });

  final String title;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withOpacity(0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF667770),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: accent,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectedStationCard extends StatelessWidget {
  const _ProjectedStationCard({required this.station});

  final Map<String, dynamic> station;

  @override
  Widget build(BuildContext context) {
    final stockout = station['stockout'] == true;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: stockout ? const Color(0xFFFFF3F1) : const Color(0xFFF1FAF5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: stockout ? const Color(0xFFE24C4B) : const Color(0xFF1F9D73),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  station['station_id']?.toString() ?? 'Unknown station',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Projected inventory: ${station['projected_inventory_litres'] ?? 0} L',
                  style: const TextStyle(
                    color: Color(0xFF53655D),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: stockout ? const Color(0xFFE24C4B) : const Color(0xFF1F9D73),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              stockout ? 'Stockout risk' : 'Protected',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
