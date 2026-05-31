// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// Responsibilities:
// - ML Kit Face Detection
// - Blur Detection
// - Lighting Detection
// - Face Validation
// ===================================================
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image/image.dart' as img;

import '../../../shared/models/face_validation_result.dart';

class FaceDetectorService {
  static const double _blurVarianceThreshold = 60.0;

  FaceDetectorService({FaceDetector? faceDetector})
      : _faceDetector =
            faceDetector ??
            FaceDetector(
              options: FaceDetectorOptions(
                enableContours: false,
                enableClassification: true,
                enableLandmarks: false,
                performanceMode: FaceDetectorMode.accurate,
              ),
            );

  final FaceDetector _faceDetector;

  Future<FaceValidationResult> validateImage(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final faces = await _faceDetector.processImage(inputImage);
    final bytes = await File(imagePath).readAsBytes();
    final metrics = _analyzeImageMetrics(bytes);

    final issues = <String>[];
    if (faces.isEmpty) {
      issues.add('No face was detected in the frame.');
    } else if (faces.length > 1) {
      issues.add('Only one face is allowed for attendance.');
    }

    if (metrics.isBlurry) {
      issues.add('The selfie is too blurry.');
    }

    if (metrics.isPoorLighting) {
      issues.add('Lighting is too low for validation.');
    }

    final isValid = issues.isEmpty;
    return FaceValidationResult(
      isValid: isValid,
      message: isValid ? 'Face validated successfully.' : issues.first,
      faceCount: faces.length,
      confidence: isValid ? 0.98 : _confidenceScore(faces.length, metrics),
      isBlurred: metrics.isBlurry,
      isPoorLighting: metrics.isPoorLighting,
      issues: issues,
      imagePath: imagePath,
    );
  }

  Future<void> dispose() async {
    await _faceDetector.close();
  }

  double _confidenceScore(int faceCount, _ImageMetrics metrics) {
    var score = 0.96;
    if (faceCount == 0) {
      score -= 0.55;
    }
    if (faceCount > 1) {
      score -= 0.40;
    }
    if (metrics.isBlurry) {
      score -= 0.25;
    }
    if (metrics.isPoorLighting) {
      score -= 0.20;
    }
    return score.clamp(0.05, 0.99);
  }

  _ImageMetrics _analyzeImageMetrics(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      return const _ImageMetrics(isBlurry: true, isPoorLighting: true);
    }

    final brightness = _averageBrightness(decoded);
    final blurScore = _laplacianVariance(decoded);

    return _ImageMetrics(
      isBlurry: blurScore < _blurVarianceThreshold,
      isPoorLighting: brightness < 85.0,
    );
  }

  double _averageBrightness(img.Image image) {
    var total = 0.0;
    var pixels = 0;
    for (final pixel in image) {
      total += (pixel.r + pixel.g + pixel.b) / 3.0;
      pixels++;
    }
    return pixels == 0 ? 0 : total / pixels;
  }

  double _laplacianVariance(img.Image image) {
    if (image.width < 3 || image.height < 3) {
      return 0;
    }

    final values = <double>[];
    for (var y = 1; y < image.height - 1; y++) {
      for (var x = 1; x < image.width - 1; x++) {
        final center = _grayAt(image, x, y);
        final north = _grayAt(image, x, y - 1);
        final south = _grayAt(image, x, y + 1);
        final west = _grayAt(image, x - 1, y);
        final east = _grayAt(image, x + 1, y);
        final laplacian = (4 * center) - north - south - west - east;
        values.add(laplacian);
      }
    }

    if (values.isEmpty) {
      return 0;
    }

    final mean = values.reduce((a, b) => a + b) / values.length;
    final variance = values
            .map((value) => math.pow(value - mean, 2).toDouble())
            .reduce((a, b) => a + b) /
        values.length;
    return variance;
  }

  double _grayAt(img.Image image, int x, int y) {
    final pixel = image.getPixel(x, y);
    return (pixel.r * 0.299) + (pixel.g * 0.587) + (pixel.b * 0.114);
  }
}

class _ImageMetrics {
  const _ImageMetrics({
    required this.isBlurry,
    required this.isPoorLighting,
  });

  final bool isBlurry;
  final bool isPoorLighting;
}