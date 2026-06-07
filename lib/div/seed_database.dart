import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> seedDatabase() async {
  final fs = FirebaseFirestore.instance;
  final now = DateTime.now();

  // 1. Overview Stats
  await fs.collection('clinic_stats').doc('overview').set({
    'activeUsers': 48200,
    'scansToday': 3410,
    'aiAccuracy': 97.4,
    'flaggedCases': 126,
    'activeUsersDelta': 12.0,
    'scansTodayDelta': 8.0,
    'aiAccuracyDelta': 1.2,
    'flaggedCasesDelta': -5.0,
    'globalCountries': 42,
    'totalScans': 1200000,
    'updatedAt': now,
  });

  // 2. Scan Activity (الأيام السبعة الماضية)
  final List<int> counts = [120, 145, 138, 162, 155, 189, 201];
  for (int i = 0; i < 7; i++) {
    final day = now.subtract(Duration(days: 6 - i));
    final dayId = day.toString().split(' ')[0];
    await fs.collection('scan_activity').doc(dayId).set({
      'count': counts[i],
      'date': dayId,
      'updatedAt': day,
    });
  }

  // 3. Conditions (اليوم الحالي)
  final currentDayId = now.toString().split(' ')[0];
  await fs.collection('conditions_daily').doc(currentDayId).set({
    'normal': 62,
    'mild': 24,
    'severe': 14,
    'date': currentDayId,
    'updatedAt': now,
  });

  // 4. Live Scans
  await fs.collection('live_scans').add({
    'patientId': 'P-4821',
    'scanType': 'Lumbar X-Ray',
    'status': 'Analyzing',
    'timestamp': now,
  });
  await fs.collection('live_scans').add({
    'patientId': 'P-4820',
    'scanType': 'Cervical MRI',
    'status': 'Complete',
    'timestamp': now,
  });

  // 5. AI Insights
  await fs.collection('ai_insights').add({
    'title': 'Lumbar issues rising',
    'description': '18% increase in lumbar flags this week',
    'severity': 'high',
    'timestamp': now,
  });
  await fs.collection('ai_insights').add({
    'title': 'Posture model updated',
    'description': 'New v3.2 improves detection by 4%',
    'severity': 'info',
    'timestamp': now,
  });

  print('✅ Database seeded successfully!');
}