import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'services/services.dart';
import 'posture_services.dart';
import 'pose_painter.dart';
import 'camera_view_screen.dart';
import 'gallery_view_screen.dart';

enum GalleryStep { front, right, left, complete }

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with TickerProviderStateMixin {
  late AppServices appServices;
  late PostureService postureService;
  late AnimationController _pageAnimationController;
  late AnimationController _cascadeAnimationController;
  late Animation<Offset> _pageSlideAnimation;
  final List<Animation<Offset>> _elementAnimations = [];
  
  bool cameraInitialized = false;
  bool isProcessing = false;

  // Gallery selection state
  GalleryStep _galleryStep = GalleryStep.front;
  List<File?> _galleryImages = [null, null, null]; // [front, right, left]
  final ImagePicker _picker = ImagePicker();

  static const int cascadeElementsCount = 5;

  @override
  void initState() {
    super.initState();
    appServices = AppServices();
    postureService = PostureService();
    _initializeAnimations();
    _initializeCamera();
  }

  void _initializeAnimations() {
    _pageAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _pageSlideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _pageAnimationController,
      curve: Curves.easeOutCubic,
    ));

    _cascadeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    for (int i = 0; i < cascadeElementsCount; i++) {
      _elementAnimations.add(
        Tween<Offset>(begin: const Offset(0.0, 0.3), end: Offset.zero)
            .animate(CurvedAnimation(
          parent: _cascadeAnimationController,
          curve: Interval(
            i * 0.15,
            (i * 0.15) + 0.6,
            curve: Curves.easeOutCubic,
          ),
        )),
      );
    }

    _pageAnimationController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _cascadeAnimationController.forward();
      }
    });
  }

  Future<void> _initializeCamera() async {
    try {
      await appServices.initCamera();
      if (mounted) {
        setState(() {
          cameraInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to initialize camera')),
        );
      }
    }
  }

  // ==========================================
  // 🟢 زر "From Gallery" - يفتح GalleryViewScreen
  // ==========================================
  Future<void> _openGalleryView() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const GalleryViewScreen(),
      ),
    );
  }

  // ==========================================
  // 🟢 زر "Take Photo" - يفتح الكاميرا فقط
  // ==========================================
  Future<void> _openCameraView() async {
    if (!cameraInitialized) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Camera is initializing...')),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraViewScreen(
          appServices: appServices,
        ),
      ),
    );

    if (result != null) {
      debugPrint('Camera result: $result');
    }
  }

  // ==========================================
  // 🟢 زر "From Gallery" - اختيار 3 صور متسلسلة
  // ==========================================
  void _startGallerySelection() {
    setState(() {
      _galleryStep = GalleryStep.front;
      _galleryImages = [null, null, null];
      isProcessing = true;
    });
    _pickNextGalleryImage();
  }

  Future<void> _pickNextGalleryImage() async {
    if (_galleryStep == GalleryStep.complete) return;

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );

      if (pickedFile == null) {
        setState(() => isProcessing = false);
        return;
      }

      final imageFile = File(pickedFile.path);

      if (mounted) {
        setState(() {
          switch (_galleryStep) {
            case GalleryStep.front:
              _galleryImages[0] = imageFile;
              _galleryStep = GalleryStep.right;
              break;
            case GalleryStep.right:
              _galleryImages[1] = imageFile;
              _galleryStep = GalleryStep.left;
              break;
            case GalleryStep.left:
              _galleryImages[2] = imageFile;
              _galleryStep = GalleryStep.complete;
              break;
            case GalleryStep.complete:
              break;
          }
        });

        _showGallerySuccessDialog();
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to pick image: $e')),
        );
      }
      setState(() => isProcessing = false);
    }
  }

  void _showGallerySuccessDialog() {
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
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              _getGalleryStepDescription(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _moveToNextGalleryStep();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[600],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  _getGalleryNextButtonText(),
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

  String _getGalleryStepDescription() {
    switch (_galleryStep) {
      case GalleryStep.front:
        return  'Front image uploaded successfully.\n\nNow upload the right-side image.';
      case GalleryStep.right:
        return  'Right-side image uploaded successfully.\n\nNow upload the left-side image.';
      case GalleryStep.left:
        return  'All required images have been uploaded.\n\nPress Analyze to continue.';
      case GalleryStep.complete:
        return '';
    }
  }
String _getGalleryNextButtonText() {
  switch (_galleryStep) {
    case GalleryStep.front:
      return 'Upload Right-Side Image';
    case GalleryStep.right:
      return 'Upload Left-Side Image';
    case GalleryStep.left:
      return 'Start Analysis';
    case GalleryStep.complete:
      return 'Close';
  }
}

  void _moveToNextGalleryStep() {
    if (_galleryStep == GalleryStep.complete) {
      _analyzeGalleryImages();
    } else {
      _pickNextGalleryImage();
    }
  }

  // ==========================================
  // 🔍 تحليل الصور الثلاث وإرسالها إلى السيرفر
  // ==========================================
  Future<void> _analyzeGalleryImages() async {
    if (_galleryImages[0] == null ||
        _galleryImages[1] == null ||
        _galleryImages[2] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All images are required')),
      );
      setState(() => isProcessing = false);
      return;
    }

    setState(() => isProcessing = true);

    try {
      final result = await postureService.sendImages(
        _galleryImages[0]!,
        _galleryImages[1]!,
        _galleryImages[2]!,
      );

      if (mounted) {
        setState(() => isProcessing = false);

        if (result != null) {
          _showAnalysisResults(result);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to analyze posture')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error analyzing gallery images: $e');
      if (mounted) {
        setState(() => isProcessing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error during analysis: $e')),
        );
      }
    }
  }

  // ==========================================
  // 📱 عرض النتائج
  // ==========================================
  void _showAnalysisResults(Map<String, dynamic> result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        title: Text(
          'Analysis Results',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildResultItem('Posture Status', result['posture_status'] ?? 'N/A'),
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
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _pageAnimationController.dispose();
    _cascadeAnimationController.dispose();
    appServices.disposeCamera();
    appServices.disposePose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _pageSlideAnimation,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top + 16),
              // Header
              SlideTransition(
                position: _elementAnimations[0],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Posture Analysis',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 28,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Capture images from multiple angles',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Upload Area
              SlideTransition(
                position: _elementAnimations[1],
                child: _buildUploadArea(context),
              ),
              const SizedBox(height: 32),
              // Action Buttons
              SlideTransition(
                position: _elementAnimations[2],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          context,
                          icon: Icons.camera_alt,
                          title: 'Take Photo',
                          subtitle: 'Capture with camera',
                          onPressed: _openCameraView,
                          isLoading: !cameraInitialized,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildActionButton(
                          context,
                          icon: Icons.image,
                          title: 'From Gallery',
                          subtitle: 'Select 3 images',
                          onPressed: _openGalleryView,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // How it works section
              SlideTransition(
                position: _elementAnimations[3],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildHowItWorksSection(context),
                ),
              ),
              const SizedBox(height: 32),
              // Features section
              SlideTransition(
                position: _elementAnimations[4],
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildFeaturesSection(context),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadArea(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.blue[200]!,
            width: 2,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(20),
          color: Colors.blue[50],
        ),
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue[100],
                ),
                padding: const EdgeInsets.all(16),
                child: Icon(
                  Icons.cloud_upload,
                  size: 48,
                  color: Colors.blue[600],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Upload Your Scan',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                'Tap to select an X-ray or MRI\nimage from your device',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
              ),
              const SizedBox(height: 20),
              Text(
                'Supported: JPEG, PNG, DICOM',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[500],
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onPressed,
    bool isLoading = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey[300]!,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue[600]!),
                  ),
                )
              else
                Icon(
                  icon,
                  size: 36,
                  color: Colors.blue[600],
                ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHowItWorksSection(BuildContext context) {
    final steps = [
      'Capture photos from front and side angles',
      'AI analyzes posture landmarks in real-time',
      'Get detailed insights and recommendations',
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How it works',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Column(
            children: List.generate(
              steps.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  bottom: index < steps.length - 1 ? 16 : 0,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue[600],
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          steps[index],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context) {
    final features = [
      {'icon': Icons.visibility, 'title': 'Real-time Detection', 'desc': 'See pose landmarks instantly'},
      {'icon': Icons.check_circle, 'title': 'Accurate Analysis', 'desc': '33-point pose detection'},
      {'icon': Icons.speed, 'title': 'Fast Processing', 'desc': 'Get results in seconds'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Key Features',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Column(
          children: List.generate(
            features.length,
            (index) => Padding(
              padding: EdgeInsets.only(
                bottom: index < features.length - 1 ? 12 : 0,
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue[100],
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      features[index]['icon'] as IconData,
                      size: 20,
                      color: Colors.blue[600],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          features[index]['title'] as String,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          features[index]['desc'] as String,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Colors.grey[600],
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}