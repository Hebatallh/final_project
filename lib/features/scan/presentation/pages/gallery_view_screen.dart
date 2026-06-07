import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'posture_services.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import '../../../auth/presentation/pages/progress_tracking_screen.dart';

// ✅ نفس PendingAnalysis المستخدمة في CameraViewScreen
import 'camera_view_screen.dart' show PendingAnalysis;
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_raduis.dart';

enum GalleryPickStep { front, right, left, complete }

class GalleryViewScreen extends StatefulWidget {
  const GalleryViewScreen({super.key});

  @override
  State<GalleryViewScreen> createState() => _GalleryViewScreenState();
}

class _GalleryViewScreenState extends State<GalleryViewScreen>
    with TickerProviderStateMixin {
  late PostureService postureService;
  late AnimationController _instructionAnimationController;
  late Animation<double> _instructionFadeAnimation;
  late Animation<Offset> _instructionSlideAnimation;

  GalleryPickStep currentStep = GalleryPickStep.front;
  List<File?> selectedImages = [null, null, null]; // [front, right, left]
  bool isProcessing = false;

  int selectedCount = 0;

  final ImagePicker _picker = ImagePicker();

  final Map<GalleryPickStep, Map<String, String>> instructionMessages = {
    GalleryPickStep.front: {
      'title': 'Front View',
      'description': 'Select a photo taken from the front\nwith arms at your sides',
      'icon': '🖼️',
    },
    GalleryPickStep.right: {
      'title': 'Right Side View',
      'description': 'Select a photo taken from the right side\nKeep the same posture',
      'icon': '➡️',
    },
    GalleryPickStep.left: {
      'title': 'Left Side View',
      'description': 'Select a photo taken from the left side\nKeep the same posture',
      'icon': '⬅️',
    },
  };

  @override
  void initState() {
    super.initState();
    postureService = PostureService();
    _initializeAnimations();
    // نبدأ الاختيار فوراً عند فتح الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pickFromGallery();
    });
  }

  void _initializeAnimations() {
    _instructionAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _instructionFadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _instructionAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    _instructionSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _instructionAnimationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _instructionAnimationController.forward();
  }

  // ==========================================
  // 🟢 اختيار صورة من المعرض
  // ==========================================
  Future<void> _pickFromGallery() async {
    if (isProcessing || currentStep == GalleryPickStep.complete) return;

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      // إذا أغلق المستخدم المعرض بدون اختيار
      if (pickedFile == null) {
        if (mounted && selectedCount == 0) {
          Navigator.pop(context); // رجوع إذا لم يختر شيئاً في البداية
        }
        return;
      }

      final imageFile = File(pickedFile.path);

      if (mounted) {
        setState(() {
          switch (currentStep) {
            case GalleryPickStep.front:
              selectedImages[0] = imageFile;
              break;
            case GalleryPickStep.right:
              selectedImages[1] = imageFile;
              break;
            case GalleryPickStep.left:
              selectedImages[2] = imageFile;
              break;
            case GalleryPickStep.complete:
              break;
          }
          selectedCount++;
        });

        // إذا اكتملت الصور الثلاث → انتقل مباشرة
        if (currentStep == GalleryPickStep.left && selectedCount == 3) {
          _handlePostPickFlow();
        } else {
          _showPickSuccess();
        }
      }
    } catch (e) {
      debugPrint('Error picking image from gallery: $e');
      if (mounted) {
        _showError('Failed to pick image: $e');
      }
    }
  }

  // ==========================================
  // ✅ نافذة نجاح الاختيار (نفس _showCaptureSuccess في CameraViewScreen)
  // ==========================================
  void _showPickSuccess() {
    _instructionAnimationController.reset();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: AppColors.surface,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.scanSuccessBg,
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(Icons.check, size: 40, color: AppColors.scanSuccessIcon),
            ),
            const SizedBox(height: 20),
            Text(
              'Image Selected Successfully',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              _getStepDescription(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.scanHintGrey,
                  ),
            ),
            AppSpacing.instance.verticalLG,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _moveToNextStep();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.scanButtonBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.smRadius,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  _getNextButtonText(),
                  style: const TextStyle(
                    color: AppColors.surface,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🔤 نصوص الخطوات (مطابقة لـ CameraViewScreen)
  // ==========================================
  String _getStepDescription() {
    switch (currentStep) {
      case GalleryPickStep.front:
        return 'Front view selected successfully!\nNow select a photo from the right side.';
      case GalleryPickStep.right:
        return 'Right side selected successfully!\nNow select a photo from the left side.';
      case GalleryPickStep.left:
        return 'All photos selected!\nPress "Analyze Posture" to continue.';
      case GalleryPickStep.complete:
        return '';
    }
  }

  String _getNextButtonText() {
    switch (currentStep) {
      case GalleryPickStep.front:
        return 'Select Right Side Photo';
      case GalleryPickStep.right:
        return 'Select Left Side Photo';
      case GalleryPickStep.left:
        return 'Analyze Posture';
      case GalleryPickStep.complete:
        return 'Done';
    }
  }

  // ==========================================
  // ➡️ الانتقال للخطوة التالية (مطابق لـ _moveToNextStep في CameraViewScreen)
  // ==========================================
  void _moveToNextStep() async {
    if (currentStep == GalleryPickStep.left) {
      _handlePostPickFlow();
      if (mounted) setState(() => currentStep = GalleryPickStep.complete);
    } else if (currentStep == GalleryPickStep.front) {
      setState(() => currentStep = GalleryPickStep.right);
      _pickFromGallery();
    } else if (currentStep == GalleryPickStep.right) {
      setState(() => currentStep = GalleryPickStep.left);
      _pickFromGallery();
    } else if (currentStep == GalleryPickStep.complete) {
      if (mounted) Navigator.pop(context);
    }

    if (currentStep != GalleryPickStep.complete) {
      _instructionAnimationController.reset();
      _instructionAnimationController.forward();
    }
  }

  // ==========================================
  // 🔀 تدفق ما بعد الاختيار (مطابق لـ _handlePostCaptureFlow في CameraViewScreen)
  // ==========================================
  void _handlePostPickFlow() {
    if (selectedImages[0] != null &&
        selectedImages[1] != null &&
        selectedImages[2] != null) {
      PendingAnalysis.save(
        selectedImages[0]!,
        selectedImages[1]!,
        selectedImages[2]!,
      );
    }

    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // ✅ مسجل → ينتقل لصفحة التحليل
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProgressTrackingScreen()),
      );
    } else {
      // ❌ غير مسجل → ينتقل إلى صفحة تسجيل الدخول مباشرة
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  SignInPage()),
      );
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.scanRed,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _instructionAnimationController.dispose();
    super.dispose();
  }

  // ==========================================
  // 🎨 UI - نفس تصميم CameraViewScreen لكن بدون preview الكاميرا
  // ==========================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pureBlack,
      body: Stack(
        children: [
          // خلفية بدلاً من preview الكاميرا
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.grey[900]!,
                    Colors.grey[850]!,
                    AppColors.pureBlack,
                  ],
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // عرض الصور المختارة حتى الآن
                    _buildSelectedImagesPreview(),
                  ],
                ),
              ),
            ),
          ),

          // تعليمات الخطوة الحالية (نفس _buildInstructionOverlay)
          if (currentStep != GalleryPickStep.complete)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SlideTransition(
                position: _instructionSlideAnimation,
                child: FadeTransition(
                  opacity: _instructionFadeAnimation,
                  child: _buildInstructionOverlay(),
                ),
              ),
            ),

          // شريط التقدم (نفس _buildProgressIndicator)
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: _buildProgressIndicator(),
          ),

          // زر الاختيار من المعرض (بدلاً من زر الكاميرا)
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPickButton(),
              ],
            ),
          ),

          // زر الإغلاق
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withValues(alpha: 0.6),
                ),
                padding: const EdgeInsets.all(AppSpacing.smValue),
                child: const Icon(Icons.close, color: AppColors.surface, size: 24),
              ),
            ),
          ),

          // Loading overlay
          if (isProcessing)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.5),
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.surface),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // عرض الصور المختارة حتى الآن
  Widget _buildSelectedImagesPreview() {
    final labels = ['Front', 'Right', 'Left'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lgValue),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          final img = selectedImages[index];
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 90,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.smRadius,
                      border: Border.all(
                        color: img != null ? AppColors.scanGreen : AppColors.pureWhite30,
                        width: 2,
                      ),
                      color: Colors.white10,
                    ),
                    child: img != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(img, fit: BoxFit.cover),
                          )
                        : const Center(
                            child: Icon(Icons.image_outlined,
                                color: Colors.white38, size: 32),
                          ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    labels[index],
                    style: TextStyle(
                      color: img != null ? Colors.green : Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // تعليمات الخطوة (مطابق لـ _buildInstructionOverlay في CameraViewScreen)
  Widget _buildInstructionOverlay() {
    final instruction = instructionMessages[currentStep];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.7),
            Colors.transparent,
          ],
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            instruction?['icon'] ?? '',
            style: const TextStyle(fontSize: 40),
          ),
          const SizedBox(height: 12),
          Text(
            instruction?['title'] ?? '',
            style: const TextStyle(
              color: AppColors.surface,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          AppSpacing.instance.verticalSM,
          Text(
            instruction?['description'] ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.pureWhite70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // شريط التقدم (مطابق لـ _buildProgressIndicator في CameraViewScreen)
  Widget _buildProgressIndicator() {
    int currentIndex = currentStep.index;
    int totalSteps = 3;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: List.generate(
              totalSteps,
              (index) => Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: index < totalSteps - 1 ? 4 : 0,
                  ),
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: index < currentIndex
                          ? AppColors.scanGreen
                          : index == currentIndex
                              ? Colors.blue
                              : AppColors.pureWhite30,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '${currentIndex + 1} of $totalSteps',
          style: const TextStyle(
            color: AppColors.surface,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // زر الاختيار من المعرض (نفس شكل _buildCaptureButton في CameraViewScreen)
  Widget _buildPickButton() {
    return GestureDetector(
      onTap: isProcessing ? null : _pickFromGallery,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isProcessing ? AppColors.scanGrey500 : AppColors.scanButtonBlue,
          boxShadow: [
            BoxShadow(
              color: AppColors.scanButtonBlue.withValues(alpha: 0.4),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.all(AppSpacing.xsValue),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isProcessing ? AppColors.scanHintGrey : Colors.blue[500],
          ),
          padding: const EdgeInsets.all(AppSpacing.mdValue),
          child: const Icon(Icons.photo_library, color: AppColors.surface, size: 32),
        ),
      ),
    );
  }
}