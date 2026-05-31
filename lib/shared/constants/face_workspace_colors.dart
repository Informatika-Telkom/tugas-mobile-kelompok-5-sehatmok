// ===================================================
// OWNER: PERSON 3
// FEATURE: FACE DETECTION
//
// SHARED MODULE
// Used by the face workspace and future shared consumers.
// Any breaking change requires team approval.
// ===================================================
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class FaceWorkspaceColors {
  const FaceWorkspaceColors._();

  static const Color deepNavy = AppColors.primaryContainer;
  static const Color safetyOrange = AppColors.secondaryContainer;
  static const Color success = Color(0xFF18A574);
  static const Color failure = Color(0xFFE54D42);
  static const Color surface = AppColors.surfaceContainerLowest;
}