import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'services/services.dart';
import 'posture_services.dart';
import 'pose_painter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

enum CaptureStep { front, right, left, complete }

class CameraViewScreen extends StatefulWidget {
  final AppServices appServices;

  const CameraViewScreen({super.key, required this.appServices});

  @override
  State<CameraViewScreen> createState() => _CameraViewScreenState();
}

class _CameraViewScreenState extends State<CameraViewScreen>
    with TickerProviderStateMixin {
  late PostureService postureService;
  late AnimationController _instructionAnimationController;
  late Animation<double> _instructionFadeAnimation;
  late Animation<Offset> _instructionSlideAnimation;

  CaptureStep currentStep = CaptureStep.front;
  List<File?> capturedImages = [null, null, null]; // [front, right, left]
  bool isProcessing = false;
  bool showInstructions = true;

  int capturedCount = 0;

  final Map<CaptureStep, Map<String, String>> instructionMessages = {
    CaptureStep.front: {
      'title': 'Front View',
      'description':
          'Stand straight facing the camera\nwith arms at your sides',
      'icon': '📷',
    },
    CaptureStep.right: {
      'title': 'Right Side View',
      'description': 'Turn to the right side\nKeep the same posture',
      'icon': '➡️',
    },
    CaptureStep.left: {
      'title': 'Left Side View',
      'description': 'Turn to the left side\nKeep the same posture',
      'icon': '⬅️',
    },
  };

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    postureService = PostureService();
    _initializeAnimations();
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

    _instructionSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _instructionAnimationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _instructionAnimationController.forward();
  }

  // ==========================================
  // 🟢 وظيفة رفع الصور من المعرض (Gallery)
  // ==========================================
  Future<void> _pickFromGallery() async {
    if (isProcessing) return;

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );

      if (pickedFile == null) return;

      final imageFile = File(pickedFile.path);

      if (mounted) {
        setState(() {
          switch (currentStep) {
            case CaptureStep.front:
              capturedImages[0] = imageFile;
              break;
            case CaptureStep.right:
              capturedImages[1] = imageFile;
              break;
            case CaptureStep.left:
              capturedImages[2] = imageFile;
              break;
            case CaptureStep.complete:
              break;
          }
          capturedCount++;
        });

        _showCaptureSuccess();
      }
    } catch (e) {
      debugPrint('Error picking image from gallery: $e');
      if (mounted) {
        _showError('Failed to pick image: $e');
      }
    }
  }

  // ==========================================
  // 🔵 وظيفة التقاط الصورة بالكاميرا
  // ==========================================
  Future<void> _capturePhoto() async {
    try {
      if (widget.appServices.controller == null ||
          !widget.appServices.controller!.value.isInitialized) {
        _showError('Camera not initialized');
        return;
      }

      setState(() => isProcessing = true);

      final image = await widget.appServices.controller!.takePicture();
      final imageFile = File(image.path);

      if (mounted) {
        setState(() {
          switch (currentStep) {
            case CaptureStep.front:
              capturedImages[0] = imageFile;
              break;
            case CaptureStep.right:
              capturedImages[1] = imageFile;
              break;
            case CaptureStep.left:
              capturedImages[2] = imageFile;
              break;
            case CaptureStep.complete:
              break;
          }
          capturedCount++;
          isProcessing = false;
        });

        _showCaptureSuccess();
      }
    } catch (e) {
      debugPrint('Error capturing image: $e');
      if (mounted) {
        setState(() => isProcessing = false);
        _showError('Failed to capture image: $e');
      }
    }
  }

  void _showCaptureSuccess() {
    _instructionAnimationController.reset();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green[100],
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(Icons.check, size: 40, color: Colors.green[700]),
            ),
            const SizedBox(height: 20),
            Text(
              'Image Selected Successfully',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              _getStepDescription(),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _moveToNextStep();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  _getNextButtonText(),
                  style: const TextStyle(
                    color: Colors.white,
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

  String _getStepDescription() {
    switch (currentStep) {
      case CaptureStep.front:
        return 'Front view captured successfully!\nNow take a photo from the right side.';
      case CaptureStep.right:
        return 'Right side captured successfully!\nNow take a photo from the left side.';
      case CaptureStep.left:
        return 'All photos captured!\nPress "Analyze Posture" to continue.';
      case CaptureStep.complete:
        return '';
    }
  }

  String _getNextButtonText() {
    switch (currentStep) {
      case CaptureStep.front:
        return 'Take Right Side Photo';
      case CaptureStep.right:
        return 'Take Left Side Photo';
      case CaptureStep.left:
        return 'Analyze Posture';
      case CaptureStep.complete:
        return 'Done';
    }
  }

  void _moveToNextStep() async {
    if (currentStep == CaptureStep.left) {
      await _analyzePosture();
      if (mounted) {
        setState(() => currentStep = CaptureStep.complete);
      }
    } else if (currentStep == CaptureStep.front) {
      setState(() => currentStep = CaptureStep.right);
    } else if (currentStep == CaptureStep.right) {
      setState(() => currentStep = CaptureStep.left);
    } else if (currentStep == CaptureStep.complete) {
      if (mounted) {
        Navigator.pop(context);
      }
    }

    if (currentStep != CaptureStep.complete) {
      _instructionAnimationController.reset();
      _instructionAnimationController.forward();
    }
  }

  Future<void> _analyzePosture() async {
    try {
      if (capturedImages[0] == null ||
          capturedImages[1] == null ||
          capturedImages[2] == null) {
        _showError('All images are required');
        return;
      }

      setState(() => isProcessing = true);

      // إرسال الصور إلى السيرفر
      final result = await postureService.sendImages(
        capturedImages[0]!,
        capturedImages[1]!,
        capturedImages[2]!,
      );

      if (mounted) {
        setState(() => isProcessing = false);

        if (result != null) {
          // ✅ تحديث قاعدة البيانات فور نجاح التحليل
          await _updateFirestoreAnalytics(result);
          _showAnalysisResults(result);
        } else {
          _showError('Failed to analyze posture');
        }
      }
    } catch (e) {
      debugPrint('Error analyzing posture: $e');
      if (mounted) {
        setState(() => isProcessing = false);
        _showError('Error during analysis: $e');
      }
    }
  }

  // ─── دالة مساعدة لتحديث Firestore ──────────────────────
  Future<void> _updateFirestoreAnalytics(Map<String, dynamic> result) async {
    final fs = FirebaseFirestore.instance;
    final dateId = DateTime.now().toString().split(' ')[0];
    final status = result['posture_status'] as String? ?? 'Normal';

    // 1. تحديث clinic_stats
    await fs.collection('clinic_stats').doc('overview').update({
      'scansToday': FieldValue.increment(1),
      'totalScans': FieldValue.increment(1),
    });

    // 2. تحديث scan_activity (اليوم)
    await fs
        .collection('scan_activity')
        .doc(dateId)
        .update({'count': FieldValue.increment(1)})
        .catchError((e) async {
          await fs.collection('scan_activity').doc(dateId).set({
            'count': 1,
            'date': dateId,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        });

    // 3. تحديث conditions_daily (حسب الحالة)
    final conditionField = status == 'Normal'
        ? 'normal'
        : (status == 'Mild' ? 'mild' : 'severe');
    await fs
        .collection('conditions_daily')
        .doc(dateId)
        .update({conditionField: FieldValue.increment(1)})
        .catchError((e) async {
          final Map<String, dynamic> newData = {
            'normal': 0,
            'mild': 0,
            'severe': 0,
            'date': dateId,
          };
          newData[conditionField] = 1;
          await fs.collection('conditions_daily').doc(dateId).set(newData);
        });

    // 4. إضافة إلى live_scans
    await fs.collection('live_scans').add({
      'patientId': 'P-${DateTime.now().millisecondsSinceEpoch}',
      'scanType': 'Spine Scan',
      'status': status,
      'timestamp': FieldValue.serverTimestamp(),
    });

    // 5. (اختياري) AI Insights إذا كانت الحالة Severe
    if (status == 'Severe') {
      await fs.collection('ai_insights').add({
        'title': 'Severe case detected',
        'description': 'Patient needs immediate attention',
        'severity': 'high',
        'timestamp': FieldValue.serverTimestamp(),
      });
    }
  }

  void _showAnalysisResults(Map<String, dynamic> result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        title: Text(
          'Analysis Results',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildResultItem(
                'Posture Status',
                result['posture_status'] ?? 'N/A',
              ),
              const SizedBox(height: 12),
              _buildResultItem(
                'Confidence',
                '${(result['confidence'] ?? 0).toStringAsFixed(2)}%',
              ),
              const SizedBox(height: 12),
              if (result['recommendations'] != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recommendations:',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      result['recommendations'] ?? 'N/A',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Widget _buildResultItem(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _instructionAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          if (widget.appServices.controller != null &&
              widget.appServices.controller!.value.isInitialized)
            Positioned.fill(
              child: ClipRect(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width:
                        widget.appServices.controller!.value.previewSize!.width,
                    height: widget
                        .appServices
                        .controller!
                        .value
                        .previewSize!
                        .height,
                    child: CameraPreview(widget.appServices.controller!),
                  ),
                ),
              ),
            )
          else
            Positioned.fill(
              child: Container(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Initializing Camera...',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          if (showInstructions && currentStep != CaptureStep.complete)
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

          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: _buildProgressIndicator(),
          ),

          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // _buildGalleryButton(),
                _buildCaptureButton(),
              ],
            ),
          ),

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
                padding: const EdgeInsets.all(8),
                child: const Icon(Icons.close, color: Colors.white, size: 24),
              ),
            ),
          ),

          if (isProcessing)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.5),
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInstructionOverlay() {
    final instruction = instructionMessages[currentStep];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.7), Colors.transparent],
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
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            instruction?['description'] ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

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
                          ? Colors.green
                          : index == currentIndex
                          ? Colors.blue
                          : Colors.white30,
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
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildCaptureButton() {
    return GestureDetector(
      onTap: isProcessing ? null : _capturePhoto,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isProcessing ? Colors.grey : Colors.blue[600],
          boxShadow: [
            BoxShadow(
              color: (Colors.blue[600] ?? Colors.blue).withValues(alpha: 0.4),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isProcessing ? Colors.grey[600] : Colors.blue[500],
          ),
          padding: const EdgeInsets.all(16),
          child: const Icon(Icons.camera, color: Colors.white, size: 32),
        ),
      ),
    );
  }

  Widget _buildGalleryButton() {
    return GestureDetector(
      onTap: isProcessing ? null : _pickFromGallery,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isProcessing ? Colors.grey : Colors.green[600],
          boxShadow: [
            BoxShadow(
              color: (Colors.green[600] ?? Colors.green).withValues(alpha: 0.4),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isProcessing ? Colors.grey[600] : Colors.green[500],
          ),
          padding: const EdgeInsets.all(16),
          child: const Icon(Icons.photo_library, color: Colors.white, size: 32),
        ),
      ),
    );
  }
}
