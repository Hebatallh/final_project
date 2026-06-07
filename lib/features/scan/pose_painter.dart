import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class PosePainter extends CustomPainter {
  final List<Pose> poses;
  final Size imageSize;

  PosePainter(this.poses, this.imageSize);

  // Draw lines between landmarks
  void _drawLines(Canvas canvas, List<PoseLandmark> landmarks, Paint paint) {
    // Head and Neck
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftEar,
      PoseLandmarkType.rightEar,
      paint,
    );

    // Shoulders and Arms
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftShoulder,
      PoseLandmarkType.rightShoulder,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftShoulder,
      PoseLandmarkType.leftElbow,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftElbow,
      PoseLandmarkType.leftWrist,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.rightShoulder,
      PoseLandmarkType.rightElbow,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.rightElbow,
      PoseLandmarkType.rightWrist,
      paint,
    );

    // Body
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftShoulder,
      PoseLandmarkType.leftHip,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.rightShoulder,
      PoseLandmarkType.rightHip,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftHip,
      PoseLandmarkType.rightHip,
      paint,
    );

    // Legs
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftHip,
      PoseLandmarkType.leftKnee,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.leftKnee,
      PoseLandmarkType.leftAnkle,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.rightHip,
      PoseLandmarkType.rightKnee,
      paint,
    );
    _drawLine(
      canvas,
      landmarks,
      PoseLandmarkType.rightKnee,
      PoseLandmarkType.rightAnkle,
      paint,
    );
  }

  void _drawLine(
    Canvas canvas,
    List<PoseLandmark> landmarks,
    PoseLandmarkType type1,
    PoseLandmarkType type2,
    Paint paint,
  ) {
    try {
      final landmark1 = landmarks.firstWhere((l) => l.type == type1);
      final landmark2 = landmarks.firstWhere((l) => l.type == type2);

      canvas.drawLine(
        Offset(landmark1.x, landmark1.y),
        Offset(landmark2.x, landmark2.y),
        paint,
      );
    } catch (e) {
      // Landmark not found, skip
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final circlePaint = Paint()
      ..color = Colors.green
      ..strokeWidth = 2;

    final linePaint = Paint()
      ..color = Colors.green.withValues(alpha: 0.7)
      ..strokeWidth = 2;

    for (final pose in poses) {
      // Draw lines
      _drawLines(canvas, pose.landmarks.values.toList(), linePaint);

      // Draw points
      for (final landmark in pose.landmarks.values) {
        canvas.drawCircle(Offset(landmark.x, landmark.y), 5, circlePaint);
      }
    }
  }

  @override
  bool shouldRepaint(PosePainter oldDelegate) =>
      poses.length != oldDelegate.poses.length;
}
