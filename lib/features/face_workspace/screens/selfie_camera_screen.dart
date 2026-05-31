// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// Responsibilities:
// - Camera Integration
// - ML Kit
// - Face Validation
// - Blur Detection
// - Lighting Detection
// - Selfie Upload
// ===================================================
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../../../shared/constants/face_workspace_colors.dart';
import '../../../shared/models/face_validation_result.dart';
import '../../../shared/routes/face_workspace_routes.dart';
import '../services/camera_service.dart';
import '../services/face_detector_service.dart';
import 'face_failed_screen.dart';
import 'face_success_screen.dart';

class SelfieCameraScreen extends StatefulWidget {
  const SelfieCameraScreen({super.key});

  @override
  State<SelfieCameraScreen> createState() => _SelfieCameraScreenState();
}

class _SelfieCameraScreenState extends State<SelfieCameraScreen> {
  final CameraService _cameraService = const CameraService();
  final FaceDetectorService _faceDetectorService = FaceDetectorService();

  CameraController? _controller;
  bool _isLoading = true;
  bool _isProcessing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final controller = await _cameraService.createFrontCameraController();
      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _errorMessage = error.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _captureAndValidate() async {
    final controller = _controller;
    if (controller == null || _isProcessing) {
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    try {
      final capturedPhoto = await _cameraService.capturePhoto(controller);
      final validationResult = await _faceDetectorService.validateImage(
        capturedPhoto.path,
      );
      // Storage upload skipped (free plan limitation)
      // Face validation result is based on detection only
      const String? uploadUrl = null;

      final resultWithUpload = validationResult.isValid
          ? validationResult.copyWith(uploadUrl: uploadUrl)
          : validationResult;

      if (!mounted) {
        return;
      }

      if (resultWithUpload.isValid) {
        // TODO(PERSON 2): forward the validated selfie to the GPS/attendance flow.
        Navigator.pushReplacement<void, bool>(
          context,
          MaterialPageRoute<void>(
            builder: (_) => FaceSuccessScreen(result: resultWithUpload),
            settings: const RouteSettings(name: FaceWorkspaceRoutes.faceSuccess),
          ),
          result: true,
        );
      } else {
        Navigator.pushReplacement<void, bool>(
          context,
          MaterialPageRoute<void>(
            builder: (_) => FaceFailedScreen(result: resultWithUpload),
            settings: const RouteSettings(name: FaceWorkspaceRoutes.faceFailed),
          ),
          result: false,
        );
      }
    } catch (error) {
      if (!mounted) {
        return;
      }

      Navigator.pushReplacement<void, bool>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => FaceFailedScreen(
            result: FaceValidationResult(
              isValid: false,
              message: error.toString(),
              faceCount: 0,
              confidence: 0,
              isBlurred: false,
              isPoorLighting: false,
              issues: <String>[error.toString()],
            ),
          ),
          settings: const RouteSettings(name: FaceWorkspaceRoutes.faceFailed),
        ),
        result: false,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _cameraService.disposeController(_controller);
    _faceDetectorService.dispose();
    super.dispose();
  }

  Widget _buildValidationChip(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: isActive ? 0.06 : 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: isActive ? 0.08 : 0.08),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: FaceWorkspaceColors.safetyOrange, size: 16),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.visible,
              softWrap: true,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: FaceWorkspaceColors.deepNavy,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              FaceWorkspaceColors.deepNavy,
              Color(0xFF071224),
              Color(0xFF03070F),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    _IconCircleButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => Navigator.maybePop(context),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Face Validation',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Align your face inside the frame and take a clear selfie.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.72),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _buildValidationChip(
                        context,
                        icon: Icons.center_focus_strong_rounded,
                        label: 'Face\nCentered',
                        isActive: true,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildValidationChip(
                        context,
                        icon: Icons.light_mode_rounded,
                        label: 'Good\nLighting',
                        isActive: true,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildValidationChip(
                        context,
                        icon: Icons.person_rounded,
                        label: 'Single\nFace',
                        isActive: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _CameraFrame(
                    isLoading: _isLoading,
                    errorMessage: _errorMessage,
                    controller: _controller,
                    child: _controller == null
                        ? const SizedBox.shrink()
                        : _CameraPreviewCrop(controller: _controller!),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  children: [
                    Text(
                      _isProcessing
                          ? 'Verifying face, blur, and lighting...'
                          : 'Make sure your full face is inside the circle.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.76),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading || _isProcessing
                            ? null
                            : _captureAndValidate,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: FaceWorkspaceColors.safetyOrange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          textStyle: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: _isProcessing
                              ? const SizedBox(
                                  key: ValueKey<String>('loading'),
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Text(
                                  key: ValueKey<String>('capture'),
                                  'Capture Selfie',
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraFrame extends StatelessWidget {
  const _CameraFrame({
    required this.isLoading,
    required this.errorMessage,
    required this.controller,
    required this.child,
  });

  final bool isLoading;
  final String? errorMessage;
  final CameraController? controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: FaceWorkspaceColors.surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (controller != null && !isLoading)
              child
            else
              _FramePlaceholder(
                isLoading: isLoading,
                errorMessage: errorMessage,
                theme: theme,
              ),
            const IgnorePointer(child: _FaceOverlay()),
          ],
        ),
      ),
    );
  }
}

class _CameraPreviewCrop extends StatelessWidget {
  const _CameraPreviewCrop({required this.controller});

  final CameraController controller;

  @override
  Widget build(BuildContext context) {
    final previewSize = controller.value.previewSize;
    if (previewSize == null) {
      return CameraPreview(controller);
    }

    return ClipRect(
      child: OverflowBox(
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: previewSize.height,
            height: previewSize.width,
            child: CameraPreview(controller),
          ),
        ),
      ),
    );
  }
}

class _FramePlaceholder extends StatelessWidget {
  const _FramePlaceholder({
    required this.isLoading,
    required this.errorMessage,
    required this.theme,
  });

  final bool isLoading;
  final String? errorMessage;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return ColoredBox(
        color: const Color(0xFF0E1D35),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  FaceWorkspaceColors.safetyOrange,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Preparing front camera...',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ColoredBox(
      color: const Color(0xFF0E1D35),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.camera_alt_outlined,
                color: FaceWorkspaceColors.safetyOrange,
                size: 44,
              ),
              const SizedBox(height: 16),
              Text(
                'Camera unavailable',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 10),
                Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FaceOverlay extends StatelessWidget {
  const _FaceOverlay();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.04),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.12),
                ],
              ),
            ),
          ),
        ),
        Center(
          child: Container(
            width: 240,
            height: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(160),
              border: Border.all(
                color: FaceWorkspaceColors.safetyOrange,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: FaceWorkspaceColors.safetyOrange.withValues(alpha: 0.22),
                  blurRadius: 18,
                  spreadRadius: 1,
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 18,
          right: 18,
          top: 18,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _FrameBadge(label: 'LIVE'),
              _FrameBadge(label: 'FACE'),
            ],
          ),
        ),
      ],
    );
  }
}

class _FrameBadge extends StatelessWidget {
  const _FrameBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
      ),
    );
  }
}


class _IconCircleButton extends StatelessWidget {
  const _IconCircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.06),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}