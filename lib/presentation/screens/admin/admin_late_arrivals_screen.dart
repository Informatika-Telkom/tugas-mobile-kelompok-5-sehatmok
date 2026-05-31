import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import 'widgets/recent_absence_tile.dart';

class AdminLateArrivalsScreen extends StatelessWidget {
  const AdminLateArrivalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Late Arrivals',
          style: GoogleFonts.inter(
            color: AppColors.primaryContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surfaceContainerLowest,
        iconTheme: const IconThemeData(color: AppColors.primaryContainer),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          RecentAbsenceTile(
            name: 'James Buckley',
            shift: 'Shift A',
            reason: 'Late (30m) - Traffic',
            avatarUrl: null,
            initials: 'JB',
            actionIcon: Icons.call,
          ),
          SizedBox(height: 8),
          RecentAbsenceTile(
            name: 'Michael Scott',
            shift: 'Shift B',
            reason: 'Late (15m)',
            avatarUrl: null,
            initials: 'MS',
            actionIcon: Icons.chat_bubble_outline,
          ),
        ],
      ),
    );
  }
}
