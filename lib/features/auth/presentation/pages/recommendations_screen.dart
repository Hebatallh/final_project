import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';
import 'package:finalproject/core/theme/size_config.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'package:finalproject/features/auth/presentation/widgets/condition_tag_widget.dart';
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
class RecommendationsScreen extends BasePageStateful {
  const RecommendationsScreen({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends BasePageState<RecommendationsScreen> {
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
  Widget buildBody(BuildContext context) {
    return Stack(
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
              AppColors.secondary,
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

                      AppSpacing.instance.verticalTopSafeAreaGap,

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

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _filters.map((f) {
                            final isActive = f == _activeFilter;
                            return Padding(
                              padding: EdgeInsets.only(right: AppSpacing.instance.sm),
                              child: ConditionTagWidget(
                                label: f,
                                isSelected: isActive,
                                isNone: f == 'All',
                                onTap: () => setState(() => _activeFilter = f),
                                showBorder: false,
                                activeGradient: LinearGradient(colors: [context.screenColors.cardBlue1, context.screenColors.accent]),
                                activeTextColor: context.screenColors.white,
                                inactiveTextColor: context.screenColors.muted,
                                inactiveBackgroundColor: context.screenColors.surfaceAlpha,
                                padding: EdgeInsets.symmetric(horizontal: AppSpacing.instance.md, vertical: AppSpacing.instance.sm),
                                borderRadius: 100,
                                shrinkWrap: true,
                              ),
                            );
                          }).toList(),
                        ),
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

            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// PROGRESS BAR (inline)
// ─────────────────────────────────────────────
class _ProgressBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;
  final bool solid;
  final Color? trackColor;

  const _ProgressBar({
    required this.value,
    required this.color,
    this.height = 6,
    this.solid = false,
    this.trackColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Stack(
        children: [
          Container(height: height, color: trackColor ?? color.withValues(alpha: 0.12)),
          FractionallySizedBox(
            widthFactor: value.clamp(0, 1),
            child: Container(
              height: height,
              decoration: BoxDecoration(
                gradient: solid ? null : LinearGradient(
                  colors: [color, color.withValues(alpha: 0.7)],
                ),
                color: solid ? color : null,
                borderRadius: BorderRadius.circular(height),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// ACHIEVEMENT CARD (inline)
// ─────────────────────────────────────────────
class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.item});

  final _Achievement item;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: AppRadius.mdRadius,
        color: item.unlocked ? cs.tertiaryContainer : cs.surfaceContainerHighest,
        border: Border.all(
          color: item.unlocked ? cs.tertiary : cs.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, color: item.unlocked ? cs.tertiary : cs.onSurfaceVariant, size: 26),
          const SizedBox(height: 10),
          Text(
            item.title,
            style: GoogleFonts.urbanist(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: context.screenColors.dark,
            ),
          ),
          AppSpacing.instance.verticalXS,
          Text(
            item.desc,
            style: GoogleFonts.urbanist(fontSize: 10, color: context.screenColors.muted),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PROGRESS ROW (inline)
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
              style: GoogleFonts.urbanist(fontSize: 11, color: context.screenColors.muted),
            ),
            const Spacer(),
            Text(
              value,
              style: GoogleFonts.urbanist(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: context.screenColors.cardBlue1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Container(
            height: 5,
            color: context.screenColors.progressTrack,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [context.screenColors.cardBlue1, context.screenColors.accent],
                  ),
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
// TAG CHIP (inline)
// ─────────────────────────────────────────────
class _Tag extends StatelessWidget {
  const _Tag({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.instance.sm, vertical: AppSpacing.instance.xs),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          AppSpacing.instance.horizontalXS,
          Text(
            label,
            style: GoogleFonts.urbanist(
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
// BACKGROUND
// ─────────────────────────────────────────────
class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1A1A2E), const Color(0xFF12121F), const Color(0xFF1E1E2E)]
              : [const Color(0xFFF0F8FF), const Color(0xFFEDE8FF), const Color(0xFFEEF8FF)],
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
            color: context.screenColors.surfaceAlpha,
            borderRadius: AppRadius.smRadius,
            border: Border.all(color: context.screenColors.border),
          ),
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 15,
            color: context.screenColors.cardBlue1,
          ),
        ),

        const SizedBox(width: 12),

        Text(
          'Recommendations',
          style: GoogleFonts.urbanist(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: context.screenColors.dark,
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
        color: context.screenColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: context.screenColors.border.withValues(alpha: 0.5),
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
                    backgroundColor: context.screenColors.progressTrack,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(context.screenColors.accent),
                  ),
                ),
                Text(
                  '$level',
                  style: GoogleFonts.urbanist(
                    color: context.screenColors.textPrimary,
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
                    color: context.screenColors.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                AppSpacing.instance.verticalXS,

                Text(
                  '${xp % (level * 100)} / ${level * 100} XP',
                  style: GoogleFonts.urbanist(
                    color: context.screenColors.textSecondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                AppSpacing.instance.verticalSM,

                ClipRRect(
                  borderRadius: AppRadius.xsRadius,
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: context.screenColors.progressTrack,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(context.screenColors.accent),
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

  Color _getColor(BuildContext context, int value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    if (isDark) {
      switch (value) {
        case 0: return const Color(0xFF2A2A3E);
        case 1: return const Color(0xFF3D2A5E);
        case 2: return const Color(0xFF5A3A8E);
        case 3: return const Color(0xFF7A4ABE);
        case 4: return const Color(0xFF9A5AEE);
        case 5: return const Color(0xFFBA6AFF);
        default: return const Color(0xFF2A2A3E);
      }
    }
    switch (value) {
      case 0: return const Color(0xFFE5E7EB);
      case 1: return const Color(0xFFE8D5FF);
      case 2: return const Color(0xFFCEA5FF);
      case 3: return const Color(0xFFB075FF);
      case 4: return const Color(0xFF9B4DFF);
      case 5: return const Color(0xFF7C2AFF);
      default: return const Color(0xFFE5E7EB);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.screenColors.surfaceAlpha,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.screenColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Activity Heatmap",
            style: GoogleFonts.urbanist(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: context.screenColors.dark,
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
                      color: _getColor(context, e.value),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "D${e.key + 1}",
                    style: GoogleFonts.urbanist(
                      fontSize: 9,
                      color: context.screenColors.muted,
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
            color: AppColors.surface,
            size: 30,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Don't break your streak!",
                  style: GoogleFonts.urbanist(
                    color: AppColors.surface,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                AppSpacing.instance.verticalXS,

                Text(
                  "You still have exercises today",
                  style: GoogleFonts.urbanist(
                    color: AppColors.surface.withValues(alpha: 0.85),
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
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                "Start",
                style: GoogleFonts.urbanist(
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
// LEVEL CARD
// ─────────────────────────────────────────────
class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level, required this.xp});

  final int level;
  final int xp;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final onGradient = cs.brightness == Brightness.dark ? cs.onSurface : cs.onPrimary;
    final double progress = xp / (level * 100);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [cs.primary, cs.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.25),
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
                  color: onGradient.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: onGradient,
                  size: 24,
                ),
              ),

              const SizedBox(width: 12),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Level $level',
                    style: GoogleFonts.urbanist(
                      color: onGradient,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  Text(
                    '$xp / ${level * 100} XP',
                    style: GoogleFonts.urbanist(
                      color: onGradient.withValues(alpha: 0.8),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),

          _ProgressBar(
            value: progress,
            color: onGradient,
            height: 8,
            solid: true,
            trackColor: onGradient.withValues(alpha: 0.2),
          ),
        ],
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
        borderRadius: AppRadius.lgRadius,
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
                  color: AppColors.surface.withValues(alpha: 0.18),
                ),
                child: const Icon(
                  Icons.emoji_events_rounded,
                  color: AppColors.surface,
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
                      style: GoogleFonts.urbanist(
                        color: AppColors.surface,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    AppSpacing.instance.verticalXS,

                    Text(
                      'Complete 3 exercises today',
                      style: GoogleFonts.urbanist(
                        color: AppColors.surface.withValues(alpha: 0.85),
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
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Colors.green,
                        size: 14,
                      ),

                        AppSpacing.instance.horizontalXS,

                      Text(
                        'Completed',
                        style: GoogleFonts.urbanist(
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

          _ProgressBar(
            value: progress,
            color: AppColors.surface,
            height: 10,
            solid: true,
            trackColor: AppColors.surface.withValues(alpha: 0.18),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(progress * 100).toInt()}% completed',
                style: GoogleFonts.urbanist(
                  color: AppColors.surface,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                '+50 XP Reward',
                style: GoogleFonts.urbanist(
                  color: AppColors.surface,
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
    final cs = Theme.of(context).colorScheme;
    final onGradient = cs.brightness == Brightness.dark ? cs.onSurface : cs.onPrimary;
    final dayProgress = done / total;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.screenColors.surfaceAlpha,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.screenColors.border),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [cs.primary, cs.secondary]),
              borderRadius: AppRadius.mdRadius,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  color: onGradient,
                  size: 30,
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$streak Day Streak',
                      style: GoogleFonts.urbanist(
                        color: onGradient,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    Text(
                      'Keep going!',
                      style: GoogleFonts.urbanist(
                        color: onGradient.withValues(alpha: 0.7),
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
            style: GoogleFonts.urbanist(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: context.screenColors.dark,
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
        color: context.screenColors.surfaceAlpha,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.screenColors.border),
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
                          color: context.screenColors.green.withValues(alpha: 0.15),
                          borderRadius: AppRadius.xsRadius,
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.check, color: context.screenColors.green, size: 12),
                            AppSpacing.instance.horizontalXS,
                            Text(
                              'Done',
                              style: GoogleFonts.urbanist(
                                color: context.screenColors.green,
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
                  style: GoogleFonts.urbanist(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: context.screenColors.dark,
                  ),
                ),

                AppSpacing.instance.verticalSM,

                Row(
                  children: [
                    _Tag(
                      icon: Icons.access_time_rounded,
                      label: exercise.duration,
                      color: context.screenColors.cardBlue1,
                    ),

                    const SizedBox(width: 6),

                    _Tag(
                      icon: Icons.fitness_center_rounded,
                      label: exercise.level,
                      color: context.screenColors.green,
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
                          : LinearGradient(
                              colors: [context.screenColors.cardBlue1, context.screenColors.accent],
                            ),
                      color: exercise.done ? context.screenColors.cardBlue1.withValues(alpha: 0.12) : null,
                      borderRadius: AppRadius.smdRadius,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          exercise.done ? 'Repeat Exercise' : 'Start Exercise',
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: exercise.done ? context.screenColors.cardBlue1 : context.screenColors.white,
                          ),
                        ),

                        const SizedBox(width: 6),

                        Icon(
                          exercise.done
                              ? Icons.refresh_rounded
                              : Icons.arrow_forward_rounded,
                          size: 16,
                          color: exercise.done ? context.screenColors.cardBlue1 : context.screenColors.white,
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




