// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// Responsibilities:
// - Camera Integration
// - Capture flow for the face workspace
// - Preview controller setup
// ===================================================
import 'package:camera/camera.dart';

class CameraService {
  const CameraService();

  Future<CameraController> createFrontCameraController({
    ResolutionPreset resolutionPreset = ResolutionPreset.high,
  }) async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      throw StateError('No cameras available on this device.');
    }

    final cameraDescription = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    final controller = CameraController(
      cameraDescription,
      resolutionPreset,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    await controller.initialize();
    return controller;
  }

  Future<XFile> capturePhoto(CameraController controller) async {
    if (!controller.value.isInitialized) {
      throw StateError('Camera controller is not initialized.');
    }

    return controller.takePicture();
  }

  Future<void> disposeController(CameraController? controller) async {
    if (controller == null) {
      return;
    }

    await controller.dispose();
  }
}