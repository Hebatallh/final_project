import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
// ─────────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────────
class _C {
  static const bg = Color(0xFFEAF0FA);

  static const card = Color(0xFFFFFFFF);
  static const cardBlue1 = Color(0xFF4A8DF4);
  static const purple = Color(0xFF7C4DFF);

  static const dark = Color(0xFF1A1A2E);
  static const muted = Color(0xFF8899BB);

  static const white = Color(0xFFFFFFFF);

  static const surfaceAlpha = Color(0xD4FFFFFF);

  static const border = Color(0x80C8D2F0);

  static const green = Color(0xFF10B981);

  static const progressTrack = Color(0xFFE5E7EB);
  static const accent = Color(0xFF4A8DF4);
  static const textPrimary = Color(0xFF1A1A2E);
  static const textSecondary = Color(0xFF8899BB);
}

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────
class _Achievement {
  final String title;
  final String desc;
  final IconData icon;
  bool unlocked = false;

  _Achievement({
    required this.title,
    required this.desc,
    required this.icon,
  });
}

class _Exercise {
  _Exercise({
    required this.imagePath,
    required this.name,
    required this.duration,
    required this.level,
    required this.category,
    required this.sets,
    this.done = false,
  });

  final String imagePath;
  final String name;
  final String duration;
  final String level;
  final String category;
  final String sets;

  bool done;
}

// ─────────────────────────────────────────────
// DATA
// ─────────────────────────────────────────────
final List<_Achievement> _achievements = [
  _Achievement(
    title: "First Step",
    desc: "Complete your first exercise",
    icon: Icons.play_arrow_rounded,
  ),
  _Achievement(
    title: "Starter Streak",
    desc: "Reach 3 day streak",
    icon: Icons.local_fire_department_rounded,
  ),
  _Achievement(
    title: "Consistency King",
    desc: "Complete 5 exercises",
    icon: Icons.verified_rounded,
  ),
];
final List<_Exercise> _allExercises = [
  _Exercise(
    imagePath: 'assets/images/p4.png',
    name: 'Doorway Chest Stretch',
    duration: '3 min',
    level: 'Beginner',
    category: 'Back',
    sets: '3 × 30s',
    done: true,
  ),
  _Exercise(
    imagePath: 'assets/images/p5.png',
    name: 'Chin Tucks',
    duration: '3 min',
    level: 'Beginner',
    category: 'Neck',
    sets: '3 × 10 reps',
  ),
  _Exercise(
    imagePath: 'assets/images/p6.png',
    name: 'Cat-Cow Stretch',
    duration: '5 min',
    level: 'Beginner',
    category: 'Core',
    sets: '2 × 12 reps',
  ),
  _Exercise(
    imagePath: 'assets/images/p7.png',
    name: 'Wall Angels',
    duration: '4 min',
    level: 'Intermediate',
    category: 'Back',
    sets: '3 × 15 reps',
  ),
  _Exercise(
    imagePath: 'assets/images/p8.png',
    name: 'Hip Flexor Stretch',
    duration: '4 min',
    level: 'Beginner',
    category: 'Core',
    sets: '2 × 30s each',
  ),
];

// ─────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────
class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({super.key});

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  String _activeFilter = 'All';

  int xp = 0;
  int level = 1;
  bool dailyCompleted = false;
  bool showReminder = true;
  final int xpPerExercise = 20;
  int streak = 3;
  late final AudioPlayer _audioPlayer;
late final ConfettiController _confettiController;

@override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  // ✅ وبعدها dispose
  @override
  void dispose() {
    _audioPlayer.dispose();
    _confettiController.dispose();
    super.dispose();
  }


  final _filters = <String>['All', 'Neck', 'Back', 'Core'];

  final Map<int, int> heatmap = <int, int>{
    0: 2,
    1: 4,
    2: 1,
    3: 0,
    4: 3,
    5: 5,
    6: 2,
  };

  List<_Exercise> get _filtered => _activeFilter == 'All'
      ? _allExercises
      : _allExercises.where((e) => e.category == _activeFilter).toList();

  double get overallProgress {
    final done = _allExercises.where((e) => e.done).length;

    return done / _allExercises.length;
  }

  double get dailyChallengeProgress {
    final done = _allExercises.where((e) => e.done).length;

    return done / 3;
  }

  void _toggleExercise(_Exercise ex) {
    setState(() {
      if (!ex.done) {
        ex.done = true;

        xp += xpPerExercise;
         showReminder = false; // إخفاء التنبيه عند التمرين

        final completedExercises = _allExercises.where((e) => e.done).length;

        if (completedExercises >= 3 && !dailyCompleted) {
          dailyCompleted = true;
          xp += 50;
        }

        if (xp >= level * 100) {
          xp = 0;
          level++;
        }
        // _achievements logic
        if (completedExercises >= 1) {
          _achievements[0].unlocked = true;
        }

        if (streak >= 3) {
          _achievements[1].unlocked = true;
        }

        if (completedExercises >= 5) {
          _achievements[2].unlocked = true;
        }

        if (xp >= level * 100) {
          xp = 0;
          level++;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: Stack(
  children: [
    const _Background(),

    Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        emissionFrequency: 0.03,
        numberOfParticles: 25,
        gravity: 0.18,
        maxBlastForce: 20,
        minBlastForce: 8,
        colors: const [
          Color(0xFF4A8DF4),
          Color(0xFF7C4DFF),
          Color(0xFF10B981),
          Color(0xFFFFB800),
          Color(0xFFFF5E62),
        ],
      ),
    ),

    SafeArea(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _TopBar(),

                  const SizedBox(height: 14),

                  if (showReminder)
                    _ReminderCard(
                      onStart: () {
                        setState(() {
                          showReminder = false;
                        });
                      },
                    ),
                    _AppleFitnessLevelCard(
                        level: level,
                        xp: xp,
                      ),

                  const SizedBox(height: 14),

                  _LevelCard(level: level, xp: xp),

                  const SizedBox(height: 12),

                  _ProgressCard(
                    done: _allExercises.where((e) => e.done).length,
                    total: _allExercises.length,
                    streak: streak,
                    weeklyProgress: overallProgress,
                  ),

                  const SizedBox(height: 12),

                  _DailyChallengeCard(
                    completed: dailyCompleted,
                    progress: dailyChallengeProgress,
                  ),

                  const SizedBox(height: 14),

                  _FilterRow(
                    filters: _filters,
                    active: _activeFilter,
                    onSelect: (f) {
                      setState(() {
                        _activeFilter = f;
                      });
                    },
                  ),

                  const SizedBox(height: 14),

                  ..._filtered.map(
                    (ex) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ExerciseCard(
                        exercise: ex,
                        onTap: () => _toggleExercise(ex),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  _HeatmapCard(data: heatmap),

                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),

          const _BottomNav(activeIndex: 1),
        ],
      ),
    ),
  ],
    ),
  );
  }
}
 
// ─────────────────────────────────────────────
// BACKGROUND
// ─────────────────────────────────────────────
class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F8FF), Color(0xFFEDE8FF), Color(0xFFEEF8FF)],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// TOP BAR
// ─────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _C.surfaceAlpha,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _C.border),
          ),
          child: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 15,
            color: _C.cardBlue1,
          ),
        ),

        const SizedBox(width: 12),

        Text(
          'Recommendations',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _C.dark,
          ),
        ),
      ],
    );
  }
}
// ─────────────────────────────────────────────
// AppleFitnessLevelCard
// ─────────────────────────────────────────────
class _AppleFitnessLevelCard extends StatelessWidget {
  final int level;
  final int xp;

  const _AppleFitnessLevelCard({
    required this.level,
    required this.xp,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = (xp / (level * 100)).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _C.border.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 68,
            height: 68,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 68,
                  height: 68,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 4,
                    backgroundColor: _C.progressTrack,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(_C.accent),
                  ),
                ),
                Text(
                  '$level',
                  style: GoogleFonts.urbanist(
                    color: _C.textPrimary,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fitness Level $level',
                  style: GoogleFonts.urbanist(
                    color: _C.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '${xp % (level * 100)} / ${level * 100} XP',
                  style: GoogleFonts.urbanist(
                    color: _C.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: _C.progressTrack,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(_C.accent),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ─────────────────────────────────────────────
// Heatmap
// ─────────────────────────────────────────────
class _HeatmapCard extends StatelessWidget {
  final Map<int, int> data;

  const _HeatmapCard({required this.data});

  Color _getColor(int value) {
    switch (value) {
      case 0:
        return const Color(0xFFE5E7EB);
      case 1:
        return const Color(0xFFBFDBFE);
      case 2:
        return const Color(0xFF60A5FA);
      case 3:
        return const Color(0xFF3B82F6);
      case 4:
        return const Color(0xFF2563EB);
      case 5:
        return const Color(0xFF1D4ED8);
      default:
        return const Color(0xFFE5E7EB);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _C.surfaceAlpha,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Activity Heatmap",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: _C.dark,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: data.entries.map((e) {
              return Column(
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: _getColor(e.value),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "D${e.key + 1}",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 9,
                      color: _C.muted,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
// ─────────────────────────────────────────────
// Reminder Card
// ─────────────────────────────────────────────
class _ReminderCard extends StatelessWidget {
  final VoidCallback onStart;

  const _ReminderCard({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF00C6FF),
            Color(0xFF0072FF),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_active_rounded,
            color: Colors.white,
            size: 30,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Don't break your streak!",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "You still have exercises today",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: onStart,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                "Start",
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.blue,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// AchievementCard
// ─────────────────────────────────────────────
class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.item});

  final _Achievement item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: item.unlocked
            ? const Color(0xFFE8FFF4)
            : const Color(0xFFF3F4F6),
        border: Border.all(
          color: item.unlocked
              ? const Color(0xFF10B981)
              : const Color(0xFFCBD5E1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            item.icon,
            color: item.unlocked
                ? const Color(0xFF10B981)
                : const Color(0xFF94A3B8),
            size: 26,
          ),

          const SizedBox(height: 10),

          Text(
            item.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: _C.dark,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            item.desc,
            style: GoogleFonts.plusJakartaSans(fontSize: 10, color: _C.muted),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// LEVEL CARD
// ─────────────────────────────────────────────
class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level, required this.xp});

  final int level;
  final int xp;

  @override
  Widget build(BuildContext context) {
    final double progress = xp / (level * 100);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [_C.cardBlue1, _C.purple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _C.cardBlue1.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level $level',
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  Text(
                    '$xp / ${level * 100} XP',
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Container(
              height: 8,
              color: Colors.white.withValues(alpha: 0.2),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress.clamp(0, 1),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// FILTER ROW
// ─────────────────────────────────────────────
class _FilterRow extends StatelessWidget {
  const _FilterRow({
    required this.filters,
    required this.active,
    required this.onSelect,
  });

  final List<String> filters;
  final String active;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isActive = f == active;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => onSelect(f),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  gradient: isActive
                      ? const LinearGradient(colors: [_C.cardBlue1, _C.purple])
                      : null,
                  color: isActive ? null : _C.surfaceAlpha,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  f,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isActive ? _C.white : _C.muted,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DAILY CHALLENGE CARD
// ─────────────────────────────────────────────
class _DailyChallengeCard extends StatelessWidget {
  const _DailyChallengeCard({
    required this.completed,
    required this.progress,
  });

  final bool completed;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF9966), Color(0xFFFF5E62)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.18),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Challenge',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Complete 3 exercises today',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              if (completed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 14,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        'Completed',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.green,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          const SizedBox(height: 9),

          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Container(
              height: 10,
              color: Colors.white.withValues(alpha: 0.18),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress.clamp(0, 1),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(progress * 100).toInt()}% completed',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                '+50 XP Reward',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROGRESS CARD
// ─────────────────────────────────────────────
class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.done,
    required this.total,
    required this.streak,
    required this.weeklyProgress,
  });

  final int done;
  final int total;
  final int streak;
  final double weeklyProgress;

  @override
  Widget build(BuildContext context) {
    final dayProgress = done / total;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _C.surfaceAlpha,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_C.cardBlue1, _C.purple]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_fire_department_rounded,
                  color: Colors.white,
                  size: 30,
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$streak Day Streak',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    Text(
                      'Keep going!',
                      style: GoogleFonts.plusJakartaSans(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          Text(
            "Achievements",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: _C.dark,
            ),
          ),

          const SizedBox(height: 10),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _achievements
                  .map((a) => _AchievementCard(item: a))
                  .toList(),
            ),
          ),

          const SizedBox(height: 14),

          _ProgressRow(
            label: "Today's Progress",
            value: '$done/$total done',
            progress: dayProgress,
          ),

          const SizedBox(height: 12),

          _ProgressRow(
            label: 'Weekly Goal',
            value: '${(weeklyProgress * 100).toInt()}%',
            progress: weeklyProgress,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROGRESS ROW
// ─────────────────────────────────────────────
class _ProgressRow extends StatelessWidget {
  const _ProgressRow({
    required this.label,
    required this.value,
    required this.progress,
  });

  final String label;
  final String value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              label,
              style: GoogleFonts.plusJakartaSans(fontSize: 11, color: _C.muted),
            ),

            const Spacer(),

            Text(
              value,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: _C.cardBlue1,
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 5,
            color: const Color(0xFFEEF2FF),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [_C.cardBlue1, _C.purple]),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// EXERCISE CARD
// ─────────────────────────────────────────────
class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.exercise, required this.onTap});

  final _Exercise exercise;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _C.surfaceAlpha,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.border),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(exercise.imagePath, fit: BoxFit.cover),

                  if (exercise.done)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _C.green.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check, color: _C.green, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              'Done',
                              style: GoogleFonts.plusJakartaSans(
                                color: _C.green,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise.name,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _C.dark,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    _Tag(
                      icon: Icons.access_time_rounded,
                      label: exercise.duration,
                      color: _C.cardBlue1,
                    ),

                    const SizedBox(width: 6),

                    _Tag(
                      icon: Icons.fitness_center_rounded,
                      label: exercise.level,
                      color: _C.green,
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                GestureDetector(
                  onTap: onTap,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      gradient: exercise.done
                          ? null
                          : const LinearGradient(
                              colors: [_C.cardBlue1, _C.purple],
                            ),
                      color: exercise.done ? const Color(0xFFF0F4FF) : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          exercise.done ? 'Repeat Exercise' : 'Start Exercise',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: exercise.done ? _C.cardBlue1 : _C.white,
                          ),
                        ),

                        const SizedBox(width: 6),

                        Icon(
                          exercise.done
                              ? Icons.refresh_rounded
                              : Icons.arrow_forward_rounded,
                          size: 16,
                          color: exercise.done ? _C.cardBlue1 : _C.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// TAG
// ─────────────────────────────────────────────
class _Tag extends StatelessWidget {
  const _Tag({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Icon(icon, size: 10, color: color),

          const SizedBox(width: 4),

          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10,
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: _C.white.withValues(alpha: 0.88),
            border: Border(top: BorderSide(color: _C.border)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                active: activeIndex == 0,
              ),
              _NavItem(
                icon: Icons.fitness_center_rounded,
                label: 'Workout',
                active: activeIndex == 1,
              ),
              GestureDetector(
                onTap: () {},
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          colors: [_C.cardBlue1, _C.purple],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _C.cardBlue1.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.document_scanner_rounded,
                        color: _C.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Scan',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 9,
                        color: _C.muted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _NavItem(
                icon: Icons.bar_chart_rounded,
                label: 'Progress',
                active: activeIndex == 3,
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                active: activeIndex == 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
  });
  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: active ? _C.cardBlue1 : _C.muted),
        const SizedBox(height: 3),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 9,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? _C.cardBlue1 : _C.muted,
          ),
        ),
      ],
    );
  }
}
