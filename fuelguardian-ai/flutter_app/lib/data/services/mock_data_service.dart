import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/risk_alert.dart';

final riskAlertsProvider = Provider<List<RiskAlert>>((ref) {
  return const [
    RiskAlert(
      title: 'Hospital Station Critical',
      severity: 'critical',
      description: 'Mumbai City Hospital has 4.2h to stockout.',
      time: '2m ago',
    ),
    RiskAlert(
      title: 'Highway Blocked',
      severity: 'high',
      description: 'NH48 corridor disrupted by monsoon flooding.',
      time: '5m ago',
    ),
    RiskAlert(
      title: 'Tanker T-04 Breakdown',
      severity: 'high',
      description: 'Dispatch optimizer reassigned nearest tanker.',
      time: '8m ago',
    ),
  ];
});
