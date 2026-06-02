import 'package:flutter/material.dart';

// ══════════════════════════════════════════════════════════════
// MODELS
// ══════════════════════════════════════════════════════════════

class GoalModel {
  final String id;
  final String name;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  bool isSelected;

  GoalModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.isSelected = false,
  });
}

class ConditionModel {
  final String id;
  final String label;
  bool isSelected;

  ConditionModel({
    required this.id,
    required this.label,
    this.isSelected = false,
  });

  bool get isNone => id == 'none';
}

class FrequencyModel {
  final String id;
  final String title;
  final String description;
  bool isSelected;

  FrequencyModel({
    required this.id,
    required this.title,
    required this.description,
    this.isSelected = false,
  });
}

// ══════════════════════════════════════════════════════════════
// CONTROLLER
// ══════════════════════════════════════════════════════════════

class PersonalizationController extends ChangeNotifier {

  // ─── Goals ──────────────────────────────────────────────────
  final List<GoalModel> goals = [
    GoalModel(id: 'reduce_back_pain', name: 'Reduce Back Pain',  icon: Icons.favorite_rounded,      iconColor: Color(0xFFE85D7A), iconBg: Color(0xFFFFF0F3)),
    GoalModel(id: 'improve_posture',  name: 'Improve Posture',   icon: Icons.monitor_heart_rounded,  iconColor: Color(0xFF3A8FD8), iconBg: Color(0xFFE8F5FF)),
    GoalModel(id: 'build_strength',   name: 'Build Strength',    icon: Icons.fitness_center_rounded, iconColor: Color(0xFF28B580), iconBg: Color(0xFFE8FFF3)),
    GoalModel(id: 'monitor_progress', name: 'Monitor Progress',  icon: Icons.access_time_rounded,    iconColor: Color(0xFFE08C25), iconBg: Color(0xFFFFF8E8)),
  ];

  void toggleGoal(String id) {
    final goal = goals.firstWhere((g) => g.id == id);
    goal.isSelected = !goal.isSelected;
    notifyListeners();
  }

  List<GoalModel> get selectedGoals => goals.where((g) => g.isSelected).toList();
  bool get canProceedStep1 => selectedGoals.isNotEmpty;

  // ─── Conditions ─────────────────────────────────────────────
  final List<ConditionModel> conditions = [
    ConditionModel(id: 'scoliosis',       label: 'Scoliosis'),
    ConditionModel(id: 'herniated_disc',  label: 'Herniated Disc'),
    ConditionModel(id: 'spinal_stenosis', label: 'Spinal Stenosis'),
    ConditionModel(id: 'lower_back_pain', label: 'Lower Back Pain'),
    ConditionModel(id: 'neck_pain',       label: 'Neck Pain'),
    ConditionModel(id: 'post_surgery',    label: 'Post-Surgery'),
    ConditionModel(id: 'sports_injury',   label: 'Sports Injury'),
    ConditionModel(id: 'none',            label: 'None'),
  ];

  void toggleCondition(String id) {
    final index = conditions.indexWhere((c) => c.id == id);
    if (index == -1) return;

    if (conditions[index].isNone) {
      for (final c in conditions) { c.isSelected = false; }
      conditions[index].isSelected = true;
    } else {
      final noneIndex = conditions.indexWhere((c) => c.isNone);
      if (noneIndex != -1) conditions[noneIndex].isSelected = false;
      conditions[index].isSelected = !conditions[index].isSelected;
    }
    notifyListeners();
  }

  List<ConditionModel> get selectedConditions => conditions.where((c) => c.isSelected).toList();
  bool get canProceedStep2 => selectedConditions.isNotEmpty;

  // ─── Frequencies ────────────────────────────────────────────
  final List<FrequencyModel> frequencies = [
    FrequencyModel(id: 'daily',   title: 'Daily',   description: 'Check in every day'),
    FrequencyModel(id: 'weekly',  title: 'Weekly',  description: 'Once a week updates'),
    FrequencyModel(id: 'monthly', title: 'Monthly', description: 'Monthly progress review'),
  ];

  void selectFrequency(String id) {
    for (final f in frequencies) { f.isSelected = f.id == id; }
    notifyListeners();
  }

  FrequencyModel? get selectedFrequency =>
      frequencies.where((f) => f.isSelected).isNotEmpty
          ? frequencies.firstWhere((f) => f.isSelected)
          : null;
  bool get canProceedStep3 => selectedFrequency != null;

  // ─── Summary ────────────────────────────────────────────────
  String get summaryText {
    final g = selectedGoals.length;
    final c = selectedConditions.length;
    return '$g goal${g != 1 ? 's' : ''} selected, $c condition${c != 1 ? 's' : ''}';
  }
}