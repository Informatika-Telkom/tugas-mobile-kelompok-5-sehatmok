// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// SHARED MODULE
// Used by the face workspace and future shared consumers.
// Any breaking change requires team approval.
// ===================================================
class FaceValidationResult {
  const FaceValidationResult({
    required this.isValid,
    required this.message,
    required this.faceCount,
    required this.confidence,
    required this.isBlurred,
    required this.isPoorLighting,
    required this.issues,
    this.imagePath,
    this.uploadUrl,
  });

  final bool isValid;
  final String message;
  final int faceCount;
  final double confidence;
  final bool isBlurred;
  final bool isPoorLighting;
  final List<String> issues;
  final String? imagePath;
  final String? uploadUrl;

  FaceValidationResult copyWith({
    bool? isValid,
    String? message,
    int? faceCount,
    double? confidence,
    bool? isBlurred,
    bool? isPoorLighting,
    List<String>? issues,
    String? imagePath,
    String? uploadUrl,
  }) {
    return FaceValidationResult(
      isValid: isValid ?? this.isValid,
      message: message ?? this.message,
      faceCount: faceCount ?? this.faceCount,
      confidence: confidence ?? this.confidence,
      isBlurred: isBlurred ?? this.isBlurred,
      isPoorLighting: isPoorLighting ?? this.isPoorLighting,
      issues: issues ?? this.issues,
      imagePath: imagePath ?? this.imagePath,
      uploadUrl: uploadUrl ?? this.uploadUrl,
    );
  }
}