import 'dart:io';
import 'package:camera/camera.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:flutter/material.dart';
import 'dart:typed_data';

class AppServices {
  CameraController? controller;
  late final PoseDetector poseDetector;
  late CameraDescription selectedCamera;

  Future<CameraController> initCamera({
    CameraLensDirection lensDirection = CameraLensDirection.front,
  }) async {
    final cams = await availableCameras();
    selectedCamera = cams.firstWhere(
      (camera) => camera.lensDirection == lensDirection,
      orElse: () => cams.first,
    );

    controller = CameraController(
      selectedCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller!.initialize();

    poseDetector = PoseDetector(
      options: PoseDetectorOptions(mode: PoseDetectionMode.stream),
    );

    return controller!;
  }

  InputImage convert(CameraImage image, CameraDescription cam) {
    final allBytes = <int>[];

    for (final plane in image.planes) {
      allBytes.addAll(plane.bytes);
    }

    final bytes = Uint8List.fromList(allBytes);

    final imageSize = Size(image.width.toDouble(), image.height.toDouble());

    InputImageRotation rotation = InputImageRotation.rotation0deg;
    if (Platform.isIOS) {
      rotation = _rotationIntToImageRotation(cam.sensorOrientation);
    }

    return InputImage.fromBytes(
      bytes: bytes,
      metadata: InputImageMetadata(
        size: imageSize,
        rotation: rotation,
        format: InputImageFormat.nv21,
        bytesPerRow: image.planes[0].bytesPerRow,
      ),
    );
  }

  InputImageRotation _rotationIntToImageRotation(int rotation) {
    switch (rotation) {
      case 90:
        return InputImageRotation.rotation90deg;
      case 180:
        return InputImageRotation.rotation180deg;
      case 270:
        return InputImageRotation.rotation270deg;
      default:
        return InputImageRotation.rotation0deg;
    }
  }

  Future<List<Pose>> processPose(InputImage input) async {
    try {
      final poses = await poseDetector.processImage(input);
      return poses;
    } catch (e) {
      debugPrint('Error processing pose: $e');
      return [];
    }
  }

  bool isPoseReady(List<Pose> poses) {
    if (poses.isEmpty) return false;

    final landmarks = poses.first.landmarks.values.toList();
    return landmarks.isNotEmpty && landmarks.length > 10;
  }

  // Get pose confidence score
  double getPoseConfidence(List<Pose> poses) {
    if (poses.isEmpty) return 0;

    final landmarks = poses.first.landmarks.values.toList();
    return (landmarks.length / 33) * 100; // ML Kit pose detection has 33 landmarks
  }

  void disposeCamera() {
    controller?.dispose();
  }

  void disposePose() {
    poseDetector.close();
  }
}
