// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// SHARED MODULE
// Used by the face workspace and future shared consumers.
// Any breaking change requires team approval.
// ===================================================
class FaceWorkspaceRoutes {
  const FaceWorkspaceRoutes._();

  static const String selfieCamera = '/face-workspace/selfie-camera';
  static const String faceSuccess = '/face-workspace/face-success';
  static const String faceFailed = '/face-workspace/face-failed';
}