import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/kpi_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  final List<_AgentStatus> _agents = const [
    _AgentStatus(
      name: 'Signal Intelligence',
      role: 'Watching traffic, weather, and road closures',
      status: 'Working on monsoon corridor scan',
      color: Color(0xFF0A84FF),
      progress: 0.82,
    ),
    _AgentStatus(
      name: 'Inventory Guardian',
      role: 'Ranking stations by fuel urgency',
      status: 'Checking hospital and airport runway reserves',
      color: Color(0xFFF2994A),
      progress: 0.74,
    ),
    _AgentStatus(
      name: 'Dispatch Optimizer',
      role: 'Rebuilding routes and ETAs',
      status: 'Rerouting T-01 and T-02 around flooded roads',
      color: Color(0xFF7C4DFF),
      progress: 0.91,
    ),
    _AgentStatus(
      name: 'Infrastructure Lens',
      role: 'Protecting hospitals, airports, and emergency hubs',
      status: 'Escalating Mumbai City Hospital to priority one',
      color: Color(0xFFE24C4B),
      progress: 0.68,
    ),
    _AgentStatus(
      name: 'Digital Twin',
      role: 'Simulating outcomes before dispatch',
      status: 'Testing backup tanker swap scenarios',
      color: Color(0xFF1F9D73),
      progress: 0.77,
    ),
    _AgentStatus(
      name: 'Master Orchestrator',
      role: 'Combining every signal into one plan',
      status: 'Publishing the final response plan',
      color: Color(0xFF00897B),
      progress: 0.95,
    ),
  ];

  final List<_DiscussionPoint> _discussion = const [
    _DiscussionPoint(
      speaker: 'Signal Intelligence',
      message:
          'Heavy rain is slowing the NH48 corridor, so westbound deliveries will miss their original slots.',
    ),
    _DiscussionPoint(
      speaker: 'Inventory Guardian',
      message:
          'Mumbai City Hospital and Panvel Emergency Hub will run low first, so they move ahead of commercial deliveries.',
    ),
    _DiscussionPoint(
      speaker: 'Dispatch Optimizer',
      message:
          'T-01 is reassigned to Mumbai City Hospital and T-02 is redirected to Panvel to prevent back-to-back stockouts.',
    ),
    _DiscussionPoint(
      speaker: 'Master Orchestrator',
      message:
          'Decision approved: protect life-critical sites first, hold retail buffers stable, and send maintenance support to T-04.',
    ),
  ];

  final List<_TankerDetail> _tankers = const [
    _TankerDetail(
      id: 'T-01',
      status: 'En route',
      liters: '28,500 L',
      fillPercent: 95,
      route: 'Navi Mumbai Depot -> Mumbai City Hospital',
      eta: '18 min',
      driver: 'A. Patil',
      health: 'Healthy',
      currentZone: 'Eastern Express diversion',
      nextAction: 'Priority unload at trauma wing reserve tank',
      accent: Color(0xFF0A84FF),
    ),
    _TankerDetail(
      id: 'T-02',
      status: 'En route',
      liters: '32,000 L',
      fillPercent: 87,
      route: 'Thane Buffer Yard -> Panvel Emergency Hub',
      eta: '22 min',
      driver: 'S. Khan',
      health: 'Healthy',
      currentZone: 'Palm Beach connector',
      nextAction: 'Top up ambulance and ICU backup storage',
      accent: Color(0xFF2D9CDB),
    ),
    _TankerDetail(
      id: 'T-03',
      status: 'Standby',
      liters: '30,000 L',
      fillPercent: 42,
      route: 'Bandra Depot -> Awaiting assignment',
      eta: 'Ready in 6 min',
      driver: 'R. Mehta',
      health: 'Ready',
      currentZone: 'Bandra reserve bay',
      nextAction: 'Hold as backup if airport demand rises',
      accent: Color(0xFF7A869A),
    ),
    _TankerDetail(
      id: 'T-04',
      status: 'Maintenance',
      liters: '0 L',
      fillPercent: 0,
      route: 'Service lane -> Repair unit',
      eta: 'Recovery team in 14 min',
      driver: 'Vehicle offline',
      health: 'Brake line fault',
      currentZone: 'Chembur maintenance shoulder',
      nextAction: 'Keep out of dispatch until repaired and cleared',
      accent: Color(0xFFE24C4B),
    ),
  ];

  final List<_CriticalSite> _criticalSites = const [
    _CriticalSite(
      name: 'Mumbai City Hospital',
      type: 'Hospital',
      riskLabel: 'Critical',
      hoursLeft: '4.8 hrs left',
      reason:
          'Emergency rooms, ICU backup generators, and oxygen support systems cannot risk a fuel gap.',
      action: 'T-01 is arriving first with protected priority routing.',
      color: Color(0xFFE24C4B),
    ),
    _CriticalSite(
      name: 'CSM Airport Services',
      type: 'Airport',
      riskLabel: 'High watch',
      hoursLeft: '6.9 hrs left',
      reason:
          'Ground operations and emergency response vehicles need a stable fuel buffer during weather disruption.',
      action: 'T-03 stays on standby if runway support demand spikes.',
      color: Color(0xFFF2994A),
    ),
    _CriticalSite(
      name: 'Panvel Emergency Hub',
      type: 'Emergency hub',
      riskLabel: 'Critical',
      hoursLeft: '4.6 hrs left',
      reason:
          'Ambulance dispatch and trauma support will be affected if reserve tanks fall below threshold.',
      action: 'T-02 has been rerouted to close the gap before threshold breach.',
      color: Color(0xFFEB5757),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FuelGuardian Control Tower'),
        backgroundColor: const Color(0xFF0B6E4F),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE7F5EE), Color(0xFFF7FBF8)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                SizedBox(
                  width: 220,
                  child: KpiCard(
                    title: 'Stockouts Prevented',
                    value: '6',
                    hint: 'Life-critical stations protected',
                  ),
                ),
                SizedBox(
                  width: 220,
                  child: KpiCard(
                    title: 'Delay Reduction',
                    value: '31 min',
                    hint: 'After autonomous rerouting',
                  ),
                ),
                SizedBox(
                  width: 220,
                  child: KpiCard(
                    title: 'Route Efficiency',
                    value: '+18%',
                    hint: 'Dynamic path optimization active',
                  ),
                ),
                SizedBox(
                  width: 220,
                  child: KpiCard(
                    title: 'Discussion Summary',
                    value: '4 decisions',
                    hint: 'All agents aligned on final plan',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _SectionCard(
              title: 'Multi-Agent Live Wall',
              subtitle:
                  'A moving view of which AI systems are active right now, built to feel alive during a hackathon demo.',
              icon: Icons.hub_outlined,
              accent: const Color(0xFF0A84FF),
              child: Column(
                children: [
                  _AgentOpsStrip(
                    animation: _pulseController,
                    agents: _agents,
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth > 900;
                      final isMedium = constraints.maxWidth > 620;
                      final cardWidth = isWide
                          ? (constraints.maxWidth - 12) / 2
                          : isMedium
                              ? constraints.maxWidth
                              : constraints.maxWidth;

                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: _agents
                            .map(
                              (agent) => SizedBox(
                                width: cardWidth,
                                child: _AgentStatusCard(
                                  agent: agent,
                                  animation: _pulseController,
                                ),
                              ),
                            )
                            .toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _SectionCard(
              title: 'Discussion Summary',
              subtitle:
                  'What the agent discussion actually decided, written in user-friendly language instead of internal jargon.',
              icon: Icons.forum_outlined,
              accent: const Color(0xFFF4A300),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF9E9),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFF7D56A)),
                    ),
                    child: const Text(
                      'Final decision: send fuel to hospitals and emergency response points first, keep airport services on watch, and use the digital twin to absorb the T-04 breakdown without triggering retail stockouts.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.55,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF463200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._discussion.asMap().entries.map(
                    (entry) => Padding(
                      padding: EdgeInsets.only(
                        bottom: entry.key == _discussion.length - 1 ? 0 : 10,
                      ),
                      child: _DiscussionBubble(
                        point: entry.value,
                        index: entry.key,
                        animation: _pulseController,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _SectionCard(
              title: 'Tanker Fleet Detail',
              subtitle:
                  'Every tanker is visible with route, cargo, ETA, operator context, and next action.',
              icon: Icons.local_shipping_outlined,
              accent: const Color(0xFF1F9D73),
              child: Column(
                children: _tankers
                    .map(
                      (tanker) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _TankerDetailCard(tanker: tanker),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 20),
            _SectionCard(
              title: 'Why Hospitals And Airports Matter',
              subtitle:
                  'The old text was confusing. This version explains the lens clearly for users and judges.',
              icon: Icons.health_and_safety_outlined,
              accent: const Color(0xFFE24C4B),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1F0),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      'Critical infrastructure lens means the AI gives extra priority to places where fuel disruption creates immediate public harm. In simple terms: hospitals, airports, and emergency hubs are not normal delivery points, so FuelGuardian protects them first when the network is under stress.',
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: Color(0xFF5B1F1E),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ..._criticalSites
                      .map(
                        (site) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _CriticalSiteCard(site: site),
                        ),
                      )
                      .toList(),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Move from overview into execution.',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF153829),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => context.go('/map'),
                    icon: const Icon(Icons.map_outlined),
                    label: const Text('Open Live Map'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF0B6E4F),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => context.go('/simulation'),
                    icon: const Icon(Icons.auto_graph_outlined),
                    label: const Text('Run Scenario'),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF1B7DBF),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withOpacity(0.14)),
        boxShadow: [
          BoxShadow(
            color: accent.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF16281E),
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF5D6E66),
                            height: 1.45,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _LiveDot extends StatelessWidget {
  const _LiveDot({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final scale = 0.75 + (math.sin(animation.value * math.pi * 2) + 1) * 0.2;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: scale,
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Color(0xFF71F29D),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Systems live',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AgentOpsStrip extends StatelessWidget {
  const _AgentOpsStrip({
    required this.animation,
    required this.agents,
  });

  final Animation<double> animation;
  final List<_AgentStatus> agents;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final sweep = (math.sin(animation.value * math.pi * 2) + 1) / 2;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F1B2D), Color(0xFF132742), Color(0xFF18355E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Agent activity stream',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '${agents.length} agents live',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: Stack(
                      children: [
                        Container(
                          height: 8,
                          color: Colors.white.withOpacity(0.08),
                        ),
                        FractionallySizedBox(
                          widthFactor: 0.18,
                          alignment: Alignment(-1 + (sweep * 2), 0),
                          child: Container(
                            height: 8,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0x000A84FF),
                                  Color(0xFF46C3FF),
                                  Color(0x000A84FF),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: agents.asMap().entries.map((entry) {
                      final index = entry.key;
                      final agent = entry.value;
                      return _AgentMiniNode(
                        agent: agent,
                        index: index + 1,
                        wide: isWide,
                        animation: animation,
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _AgentMiniNode extends StatelessWidget {
  const _AgentMiniNode({
    required this.agent,
    required this.index,
    required this.wide,
    required this.animation,
  });

  final _AgentStatus agent;
  final int index;
  final bool wide;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final pulse = 0.55 +
            (((math.sin((animation.value * math.pi * 2) + index) + 1) / 2) *
                0.45);

        return Container(
          width: wide ? 250 : double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: agent.color.withOpacity(0.16),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: agent.color.withOpacity(pulse),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: agent.color.withOpacity(0.5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agent.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      agent.shortStatus,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.72),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '${(agent.progress * 100).round()}%',
                style: TextStyle(
                  color: agent.color,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AgentStatusCard extends StatelessWidget {
  const _AgentStatusCard({
    required this.agent,
    required this.animation,
  });

  final _AgentStatus agent;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final pulse = 0.985 +
            (((math.sin(animation.value * math.pi * 2) + 1) / 2) * 0.015);

        return Transform.scale(
          scale: pulse,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FBFD),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE6EEF8)),
              boxShadow: [
                BoxShadow(
                  color: agent.color.withOpacity(0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: agent.color.withOpacity(0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.memory_rounded,
                        color: agent.color,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            agent.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              color: Color(0xFF192B22),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            agent.role,
                            style: const TextStyle(
                              color: Color(0xFF63756D),
                              height: 1.35,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: agent.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Working',
                        style: TextStyle(
                          color: agent.color,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFEAF0F6)),
                  ),
                  child: Text(
                    agent.status,
                    style: const TextStyle(
                      color: Color(0xFF20372B),
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      'Completion',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${(agent.progress * 100).round()}%',
                      style: TextStyle(
                        color: agent.color,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 10,
                    value: agent.progress,
                    backgroundColor: const Color(0xFFEAF1F7),
                    valueColor: AlwaysStoppedAnimation<Color>(agent.color),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DiscussionBubble extends StatelessWidget {
  const _DiscussionBubble({
    required this.point,
    required this.index,
    required this.animation,
  });

  final _DiscussionPoint point;
  final int index;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final offset = math.sin((animation.value * math.pi * 2) + index) * 3;
        return Transform.translate(
          offset: Offset(index.isEven ? offset : -offset, 0),
          child: Align(
            alignment: index.isEven ? Alignment.centerLeft : Alignment.centerRight,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 560),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: index.isEven ? const Color(0xFFF1F8F4) : const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    point.speaker,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF183127),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    point.message,
                    style: const TextStyle(
                      height: 1.5,
                      color: Color(0xFF41524A),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TankerDetailCard extends StatelessWidget {
  const _TankerDetailCard({required this.tanker});

  final _TankerDetail tanker;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tanker.accent.withOpacity(0.22), width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: tanker.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  tanker.id,
                  style: TextStyle(
                    color: tanker.accent,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  tanker.status,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
              Text(
                '${tanker.fillPercent}%',
                style: TextStyle(
                  color: tanker.accent,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _InfoPill(label: 'Fuel load', value: tanker.liters),
              _InfoPill(label: 'ETA', value: tanker.eta),
              _InfoPill(label: 'Driver', value: tanker.driver),
              _InfoPill(label: 'Health', value: tanker.health),
            ],
          ),
          const SizedBox(height: 14),
          _DetailLine(label: 'Route', value: tanker.route),
          const SizedBox(height: 8),
          _DetailLine(label: 'Current zone', value: tanker.currentZone),
          const SizedBox(height: 8),
          _DetailLine(label: 'Next action', value: tanker.nextAction),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              minHeight: 9,
              value: tanker.fillPercent / 100,
              backgroundColor: tanker.accent.withOpacity(0.09),
              valueColor: AlwaysStoppedAnimation<Color>(tanker.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _CriticalSiteCard extends StatelessWidget {
  const _CriticalSiteCard({required this.site});

  final _CriticalSite site;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: site.color.withOpacity(0.22), width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  site.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: site.color,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  site.riskLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${site.type} | ${site.hoursLeft}',
            style: TextStyle(
              color: site.color,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            site.reason,
            style: const TextStyle(height: 1.5, color: Color(0xFF495A52)),
          ),
          const SizedBox(height: 8),
          Text(
            site.action,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              height: 1.4,
              color: Color(0xFF183127),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8F6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF708179),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF173026),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 13,
          height: 1.45,
          color: Color(0xFF3D4D46),
        ),
        children: [
          TextSpan(
            text: '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

class _AgentStatus {
  const _AgentStatus({
    required this.name,
    required this.role,
    required this.status,
    required this.color,
    required this.progress,
  });

  final String name;
  final String role;
  final String status;
  final Color color;
  final double progress;

  String get shortStatus => status.replaceFirst('Working on ', '');
}

class _DiscussionPoint {
  const _DiscussionPoint({
    required this.speaker,
    required this.message,
  });

  final String speaker;
  final String message;
}

class _TankerDetail {
  const _TankerDetail({
    required this.id,
    required this.status,
    required this.liters,
    required this.fillPercent,
    required this.route,
    required this.eta,
    required this.driver,
    required this.health,
    required this.currentZone,
    required this.nextAction,
    required this.accent,
  });

  final String id;
  final String status;
  final String liters;
  final int fillPercent;
  final String route;
  final String eta;
  final String driver;
  final String health;
  final String currentZone;
  final String nextAction;
  final Color accent;
}

class _CriticalSite {
  const _CriticalSite({
    required this.name,
    required this.type,
    required this.riskLabel,
    required this.hoursLeft,
    required this.reason,
    required this.action,
    required this.color,
  });

  final String name;
  final String type;
  final String riskLabel;
  final String hoursLeft;
  final String reason;
  final String action;
  final Color color;
}
