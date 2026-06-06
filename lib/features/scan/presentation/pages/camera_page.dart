// import 'dart:io';
// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/foundation.dart';
// import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

// import 'Services/services.dart';         // كلاس AppServices الخاص بكِ
// import 'pose_painter.dart';     // كلاس الرسام الخاص بكِ
// import 'posture_services.dart';  // كلاس الخدمة للرفع للبايثون

// class CameraPage extends StatefulWidget {
//   const CameraPage({super.key});

//   @override
//   State<CameraPage> createState() => _CameraPageState();
// }

// class _CameraPageState extends State<CameraPage> {
//   final AppServices service = AppServices();
//   final PostureService postureApiService = PostureService();

//   CameraController? controller;
//   List<Pose> poses = [];

//   int step = 0;
//   bool ready = false;
//   bool processing = false;
//   bool isAiAnalyzing = false;
//   bool isLiveCameraMode = false; // التحكم في الانتقال لبث الكاميرا

//   File? frontImage;
//   File? rightImage;
//   File? leftImage;

//   String get stepText => [
//         "📸 Front View Picture",
//         "➡️ Right Side Picture",
//         "⬅️ Left Side Picture"
//       ][step];

//   @override
//   void initState() {
//     super.initState();
//     _initCameraBackground();
//   }

//   Future<void> _initCameraBackground() async {
//     controller = await service.initCamera();
//     setState(() {});
//   }

//   void _startLiveStreaming() {
//     setState(() => isLiveCameraMode = true);
//     controller!.startImageStream((image) async {
//       if (processing || isAiAnalyzing) return;
//       processing = true;

//       final input = _convert(image, controller!.description);
//       final result = await service.processPose(input);

//       if (mounted) {
//         setState(() {
//           poses = result;
//           ready = service.isPoseReady(result, step);
//         });
//       }
//       processing = false;
//     });
//   }

//   // التقاط الصورة من البث الحي
//   Future<void> _captureLivePhoto() async {
//     if (controller == null || !controller!.value.isInitialized) return;
//     try {
//       await controller!.stopImageStream();
//       final XFile photo = await controller!.takePicture();
//       _saveImageAndAdvance(File(photo.path));
//     } catch (e) {
//       print("❌ Error capturing photo: $e");
//     }
//   }

//   void _saveImageAndAdvance(File imageFile) {
//     if (step == 0) frontImage = imageFile;
//     if (step == 1) rightImage = imageFile;
//     if (step == 2) leftImage = imageFile;

//     if (step < 2) {
//       setState(() {
//         step++;
//         ready = false;
//         isLiveCameraMode = false; // يعود للواجهة الإرشادية للخطوة التالية
//         poses = [];
//       });
//     } else {
//       // اكتمال التقاط الـ 3 صور بنجاح -> إرسال للبايثون
//       _sendDataToPythonBackend();
//     }
//   }

//   Future<void> _sendDataToPythonBackend() async {
//     setState(() => isAiAnalyzing = true);
//     final result = await postureApiService.sendImages(frontImage!, rightImage!, leftImage!);
//     setState(() => isAiAnalyzing = false);

//     if (result != null) {
//       _showResultDialog(result);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('❌ Failed to analyze. Check Python Server.')),
//       );
//       _resetWorkflow();
//     }
//   }

//   void _showResultDialog(Map<String, dynamic> result) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         title: Text("🩺 Spine Score: ${result['posture_health_score']}/100", style: const TextStyle(color: Colors.blue)),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Diagnosis: ${result['label']}", style: const TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 8),
//             Text("Description: ${result['description']}"),
//             Text("Kyphosis: ${result['kyphosis_percentage']}%"),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//  _resetWorkflow();
//             },
//             child: const Text("Done"),
//           )
//         ],
//       ),
//     );
//   }

//   void _resetWorkflow() {
//     setState(() {
//       step = 0;
//       ready = false;
//       isLiveCameraMode = false;
//       frontImage = null;
//       rightImage = null;
//       leftImage = null;
//       poses = [];
//     });
//   }

//   InputImage _convert(CameraImage image, CameraDescription cam) {
//     final bytes = WriteBuffer();
//     for (final p in image.planes) {
//       bytes.putUint8List(p.bytes);
//     }
//     return InputImage.fromBytes(
//       bytes: bytes.done().buffer.asUint8List(),
//       metadata: InputImageMetadata(
//         size: Size(image.width.toDouble(), image.height.toDouble()),
//         rotation: InputImageRotation.rotation0deg,
//         format: InputImageFormat.nv21,
//         bytesPerRow: image.planes[0].bytesPerRow,
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     service.disposeCamera();
//     service.disposePose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFC), // لون الخلفية الأبيض الناعم من التصميم
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text("AI Spine Scan", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
//         centerTitle: true,
//         leading: isLiveCameraMode
//             ? IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.black),
//                 onPressed: () => setState(() => isLiveCameraMode = false),
//               )
//             : null,
//       ),
//       body: isAiAnalyzing
//           ? const Center(child: CircularProgressIndicator())
//           : isLiveCameraMode
//               ? _buildLiveCameraView()
//               : _buildDefaultScanUI(),

//       bottomNavigationBar: _buildBottomNavigationBar(),
//     );
//   }

//   // 1️⃣ الواجهة الافتراضية مع الاحتفاظ بزر الكاميرا فقط وإلغاء الاستوديو
//   Widget _buildDefaultScanUI() {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(24.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const SizedBox(height: 10),
//           Text(
//             "Step ${step + 1} of 3: $stepText",
//             style: TextStyle(fontSize: 16, color: Colors.grey[600], fontWeight: FontWeight.w500),
//           ),
//           const SizedBox(height: 25),

//           // صندوق العرض المطابق للتصميم
//           Container(
//             width: double.infinity,
//             height: 260,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(color: Colors.blue.withOpacity(0.3), width: 1.5),
//               boxShadow: [
//                 BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
//               ],
//             ),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 30,
//                   backgroundColor: Colors.blue[50],
//                   child: const Icon(Icons.camera_enhance_outlined, size: 30, color: Colors.blue),
//                 ),
//                 const SizedBox(height: 16),
//                 const Text("Live Posture Scan", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Real-time spinal alignment check using AI framework.",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 40),

//           // الزر الوحيد المتبقي: فتح الكاميرا الذكية المباشرة
//           _buildMenuButton(
//             icon: Icons.camera_alt_outlined,
//             title: "Take Photo",
//             subtitle: "Capture with live camera analysis",
//             onTap: _startLiveStreaming,
//           ),
//         ],
//       ),
//  );
//   }

//   // 2️⃣ واجهة الكاميرا الحية المدمج بها الـ ML Kit والـ Paint
//   Widget _buildLiveCameraView() {
//     if (controller == null || !controller!.value.isInitialized) {
//       return const Center(child: CircularProgressIndicator());
//     }
//     return Stack(
//       children: [
//         CameraPreview(controller!),
//         CustomPaint(
//           painter: PosePainter(poses),
//           child: Container(),
//         ),
//         Positioned(
//           top: 20,
//           left: 20,
//           right: 20,
//           child: Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: Colors.black12,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Text(
//               "$stepText\n${ready ? "✅ System Ready - Stay Still" : "⚠️ Adjust Position (Align Skeleton)"}",
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.white, fontSize: 14),
//             ),
//           ),
//         ),
//         Positioned(
//           bottom: 40,
//           left: 40,
//           right: 40,
//           child: SizedBox(
//             height: 50,
//             child: ElevatedButton(
//               onPressed: ready ? _captureLivePhoto : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: ready ? Colors.green : Colors.grey,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
//               ),
//               child: Text(ready ? "Capture Layout 📸" : "Aligning Body Structure..."),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildMenuButton({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.grey[200]!),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, size: 28, color: Colors.blue),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black)),
//                   const SizedBox(height: 2),
//                   Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
//                 ],
//               ),
//                 ),
//             Icon(Icons.chevron_right, color: Colors.grey[400]),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildBottomNavigationBar() {
//     return BottomNavigationBar(
//       type: BottomNavigationBarType.fixed,
//       backgroundColor: Colors.white,
//       selectedItemColor: Colors.blue,
//       unselectedItemColor: Colors.grey[400],
//       currentIndex: 2,
//       items: const [
//         BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
//         BottomNavigationBarItem(icon: Icon(Icons.lightbulb_outline), label: "Tips"),
//         BottomNavigationBarItem(icon: CircleAvatar(radius: 22, backgroundColor: Colors.blue, child: Icon(Icons.center_focus_strong, color: Colors.white)), label: "Scan"),
//         BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: "Progress"),
//         BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
//       ],
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'Services/services.dart';
import 'posture_services.dart';
import 'pose_painter.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({Key? key}) : super(key: key);

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> with TickerProviderStateMixin {
  late AnimationController _pageController;
  final AppServices _appServices = AppServices();
  final PostureService _postureService = PostureService();

  List<Pose> _poses = [];
  bool _isProcessing = false;
  bool _showPoseOverlay = true;
  double _poseConfidence = 0;

  // Store three photos (front, right, left)
  File? _frontImage;
  File? _rightImage;
  File? _leftImage;
  int _capturedCount = 0;

  @override
  void initState() {
    super.initState();
    _pageController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _pageController.forward();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      await _appServices.initCamera();
      setState(() {});
      _startPoseDetection();
    } catch (e) {
      print('Error initializing camera: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error initializing camera: $e')),
      );
    }
  }

  void _startPoseDetection() {
    if (_appServices.controller == null) return;

    _appServices.controller!.startImageStream((image) async {
      if (!_isProcessing) {
        _isProcessing = true;

        try {
          final inputImage = _appServices.convert(
            image,
            _appServices.selectedCamera,
          );

          final poses = await _appServices.processPose(inputImage);

          if (mounted) {
            setState(() {
              _poses = poses;
              _poseConfidence = _appServices.getPoseConfidence(poses);
            });
          }
        } catch (e) {
          print('Error in pose detection: $e');
        } finally {
          _isProcessing = false;
        }
      }
    });
  }

  Future<void> _capturePhoto(String position) async {
    try {
      final image = await _appServices.controller!.takePicture();
      final file = File(image.path);

      setState(() {
        if (position == 'front') {
          _frontImage = file;
        } else if (position == 'right') {
          _rightImage = file;
        } else if (position == 'left') {
          _leftImage = file;
        }
        _capturedCount++;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Photo captured from $position position'),
          backgroundColor: Colors.green,
        ),
      );

      // If all three photos are captured
      if (_capturedCount == 3) {
        await _analyzeAllPostures();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error capturing photo: $e')),
      );
    }
  }

  Future<void> _analyzeAllPostures() async {
    if (_frontImage == null || _rightImage == null || _leftImage == null) {
      return;
    }

    _showLoadingDialog('Analyzing posture...');

    try {
      final result = await _postureService.sendImages(
        _frontImage!,
        _rightImage!,
        _leftImage!,
      );

      if (mounted) {
        Navigator.pop(context); // Close loading dialog
        if (result != null) {
          _showAnalysisResult(result);
          _resetCaptures();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Analysis failed, please try again')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _showAnalysisResult(Map<String, dynamic> result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Analysis Results'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ...result.entries.map((e) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      '${e.key}: ${e.value}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  )),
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

  void _showLoadingDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(message),
            ],
          ),
        ),
      ),
    );
  }

  void _resetCaptures() {
    setState(() {
      _frontImage = null;
      _rightImage = null;
      _leftImage = null;
      _capturedCount = 0;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _appServices.disposePose();
    _appServices.disposeCamera();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: _pageController, curve: Curves.easeOutCubic),
        ),
        child: Scaffold(
          backgroundColor: const Color(0xFFF5F7FA),
          body: SafeArea(
            child: _appServices.controller != null &&
                    _appServices.controller!.value.isInitialized
                ? Column(
                    children: [
                      // Header
                      _buildHeader()
                          .animate(onPlay: (controller) => controller.repeat())
                          .slideX(
                            duration: 600.ms,
                            delay: 100.ms,
                            begin: 1,
                            end: 0,
                            curve: Curves.easeOutCubic,
                          )
                          .fadeIn(duration: 600.ms, delay: 100.ms),

                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          children: [
                            const SizedBox(height: 20),

                            // Camera Preview with Pose Overlay
                            if (_showPoseOverlay)
                              _buildCameraPreview()
                                  .animate()
                                  .slideX(
                                    duration: 600.ms,
                                    delay: 200.ms,
                                    begin: 1,
                                    end: 0,
                                    curve: Curves.easeOutCubic,
                                  )
                                  .fadeIn(duration: 600.ms, delay: 200.ms),

                            const SizedBox(height: 16),

                            // Pose Confidence
                            if (_poseConfidence > 0)
                              _buildConfidenceIndicator()
                                  .animate()
                                  .slideX(
                                    duration: 600.ms,
                                    delay: 250.ms,
                                    begin: 1,
                                    end: 0,
                                    curve: Curves.easeOutCubic,
                                  )
                                  .fadeIn(duration: 600.ms, delay: 250.ms),

                            const SizedBox(height: 24),

                            // Capture Buttons
                            _buildCaptureButtons()
                                .animate()
                                .slideX(
                                  duration: 600.ms,
                                  delay: 300.ms,
                                  begin: 1,
                                  end: 0,
                                  curve: Curves.easeOutCubic,
                                )
                                .fadeIn(duration: 600.ms, delay: 300.ms),

                            const SizedBox(height: 24),

                            // Status
                            if (_capturedCount > 0)
                              _buildCaptureStatus()
                                  .animate()
                                  .slideX(
                                    duration: 600.ms,
                                    delay: 350.ms,
                                    begin: 1,
                                    end: 0,
                                    curve: Curves.easeOutCubic,
                                  )
                                  .fadeIn(duration: 600.ms, delay: 350.ms),

                            const SizedBox(height: 24),

                            // How it works Section
                            _buildHowItWorksSection()
                                .animate()
                                .slideX(
                                  duration: 600.ms,
                                  delay: 400.ms,
                                  begin: 1,
                                  end: 0,
                                  curve: Curves.easeOutCubic,
                                )
                                .fadeIn(duration: 600.ms, delay: 400.ms),

                            const SizedBox(height: 30),
                          ],
                        ),
                      ),

                      // Bottom Navigation
                      _buildBottomNav()
                          .animate()
                          .slideX(
                            duration: 600.ms,
                            delay: 500.ms,
                            begin: 1,
                            end: 0,
                            curve: Curves.easeOutCubic,
                          )
                          .fadeIn(duration: 600.ms, delay: 500.ms),
                    ],
                  )
                : const Center(
                    child: CircularProgressIndicator(),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.black87,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI Spine Scan',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Upload X-ray or MRI for analysis',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraPreview() {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFB3D9F2), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            CameraPreview(_appServices.controller!),
            if (_poses.isNotEmpty && _showPoseOverlay)
              CustomPaint(
                painter: PosePainter(
                  _poses,
                  Size(
                    _appServices.controller!.value.previewSize?.height ?? 0,
                    _appServices.controller!.value.previewSize?.width ?? 0,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfidenceIndicator() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Detection Confidence',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${_poseConfidence.toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2196F3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _poseConfidence / 100,
              minHeight: 6,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                _poseConfidence > 70 ? Colors.green : Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaptureButtons() {
    return Column(
      children: [
        const Text(
          'Capture photos from three angles',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _captureButton(
                'Front',
                _frontImage != null,
                () => _capturePhoto('front'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _captureButton(
                'Right',
                _rightImage != null,
                () => _capturePhoto('right'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _captureButton(
                'Left',
                _leftImage != null,
                () => _capturePhoto('left'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _captureButton(String label, bool isCapture, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isCapture ? Colors.green : const Color(0xFF2196F3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              isCapture ? Icons.check_circle : Icons.camera_alt,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCaptureStatus() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Captured $_capturedCount of 3 photos',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2196F3),
                ),
              ),
              if (_capturedCount > 0)
                GestureDetector(
                  onTap: _resetCaptures,
                  child: const Text(
                    'Reset',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _capturedCount / 3,
              minHeight: 6,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF2196F3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowItWorksSection() {
    final steps = [
      'Upload your spine scan image',
      'AI analyzes the image in seconds',
      'Get detailed insights and recommendations',
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How it works',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(
            steps.length,
            (index) => Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3F2FD),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2196F3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        steps[index],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[700],
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
                if (index < steps.length - 1) const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_outlined, 'Home'),
          _navItem(Icons.lightbulb_outline, 'Tips'),
          _centerScanButton(),
          _navItem(Icons.trending_up_outlined, 'Progress'),
          _navItem(Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.grey[600], size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _centerScanButton() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00BCD4), Color(0xFF2196F3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00BCD4).withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(14),
          child: const Icon(
            Icons.dashboard_customize,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }
}
