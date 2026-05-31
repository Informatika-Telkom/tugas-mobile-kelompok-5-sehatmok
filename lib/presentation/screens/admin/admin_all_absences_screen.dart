import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import 'widgets/recent_absence_tile.dart';

class AdminAllAbsencesScreen extends StatelessWidget {
  const AdminAllAbsencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('All Absences', style: GoogleFonts.inter(color: AppColors.primaryContainer, fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.surfaceContainerLowest,
        iconTheme: const IconThemeData(color: AppColors.primaryContainer),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          RecentAbsenceTile(
            name: 'Marcus Chen',
            shift: 'Shift A',
            reason: 'Unexcused',
            avatarUrl: null,
            initials: 'MC',
            actionIcon: Icons.call,
          ),
          SizedBox(height: 8),
          RecentAbsenceTile(
            name: 'Elena Rodriguez',
            shift: 'Shift B',
            reason: 'Sick Leave',
            avatarUrl: null,
            initials: 'ER',
            actionIcon: Icons.chat_bubble_outline,
          ),
          SizedBox(height: 8),
          RecentAbsenceTile(
            name: 'James Buckley',
            shift: 'Shift A',
            reason: 'Late (30m)',
            avatarUrl: null,
            initials: 'JB',
            actionIcon: Icons.call,
          ),
          SizedBox(height: 8),
          RecentAbsenceTile(
            name: 'Sarah Jenkins',
            shift: 'Shift C',
            reason: 'Annual Leave',
            avatarUrl: null,
            initials: 'SJ',
            actionIcon: Icons.chat_bubble_outline,
          ),
        ],
      ),
    );
  }
}
