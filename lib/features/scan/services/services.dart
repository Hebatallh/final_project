import 'package:camera/camera.dart';

class AppServices {
  CameraController? controller;

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isNotEmpty) {
      controller = CameraController(cameras[0], ResolutionPreset.high);
      await controller!.initialize();
    }
  }

  void disposeCamera() {
    controller?.dispose();
    controller = null;
  }

  void disposePose() {
    // cleanup pose detector if needed
  }
}
