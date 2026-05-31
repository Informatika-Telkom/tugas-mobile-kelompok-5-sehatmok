import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FaceSuccessScreen extends StatelessWidget {
  const FaceSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verification Success'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              size: 80,
              color: AppColors.onTertiaryContainer,
            ),
            const SizedBox(height: 16),
            Text(
              'Face Verified',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.primaryContainer,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'This screen is handled by another team member.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
