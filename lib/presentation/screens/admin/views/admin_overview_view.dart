import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../widgets/admin_summary_card.dart';
import '../widgets/recent_absence_tile.dart';
import '../widgets/weekly_attendance_chart.dart';
import '../admin_salaries_screen.dart';
import '../admin_shift_overlap_screen.dart';
import '../admin_questions_screen.dart';
import '../admin_all_absences_screen.dart';
import '../admin_late_arrivals_screen.dart';
import '../admin_pending_approvals_screen.dart';

class AdminOverviewView extends StatefulWidget {
  const AdminOverviewView({super.key});

  @override
  State<AdminOverviewView> createState() => _AdminOverviewViewState();
}

class _AdminOverviewViewState extends State<AdminOverviewView> {
  String selectedFilter = 'This Week';

  Future<void> _exportDailyReport(BuildContext context) async {
    try {
      // Create some dummy data for export
      List<List<dynamic>> rows = [];
      rows.add(["Name", "Status", "Time", "Shift"]);
      rows.add(["Marcus Chen", "Absent", "-", "Shift A"]);
      rows.add(["Elena Rodriguez", "Sick Leave", "-", "Shift B"]);
      rows.add(["James Buckley", "Late", "09:30 AM", "Shift A"]);

      String csv = const ListToCsvConverter().convert(rows);

      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/daily_report_${DateTime.now().toIso8601String().split('T')[0]}.csv');
      await file.writeAsString(csv);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Report exported to ${file.path}')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLowest,
        elevation: 0,
        title: Row(
          children: [
            Image.asset(
              'assets/icon/no-text.png',
              width: 32,
              height: 32,
            ),
            const SizedBox(width: 8),
            Text(
              'HadirMok',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryContainer,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primaryContainer),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Admin Dashboard',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Real-time attendance and operational status.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _exportDailyReport(context),
                icon: const Icon(Icons.download, color: Colors.white),
                label: Text(
                  'Export Daily Report',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Total Present
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.outlineVariant, width: 1),
              ),
              clipBehavior: Clip.hardEdge,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 4,
                      color: AppColors.primaryContainer,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TOTAL PRESENT',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurfaceVariant,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '48',
                              style: GoogleFonts.inter(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AdminLateArrivalsScreen()),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: const AdminSummaryCard(
                      title: 'LATE ARRIVALS',
                      value: '2',
                      subtitle: '+1 from yesterday',
                      subtitleColor: AppColors.error,
                      icon: Icons.access_time,
                      iconColor: AppColors.secondary,
                      borderColor: AppColors.outlineVariant,
                      leftBorderColor: AppColors.secondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AdminPendingApprovalsScreen()),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: const AdminSummaryCard(
                      title: 'PENDING APPROVALS REVIEW',
                      value: '5',
                      subtitle: 'Needs immediate review',
                      subtitleColor: AppColors.tertiaryContainer,
                      icon: Icons.pending_actions,
                      iconColor: AppColors.onSurfaceVariant,
                      borderColor: AppColors.outlineVariant,
                      leftBorderColor: AppColors.onTertiaryContainer, // Using a stronger green
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Weekly Attendance Chart
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outlineVariant, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Weekly Attendance',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      _WeeklyFilterDropdown(
                        value: selectedFilter,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            setState(() {
                              selectedFilter = newValue;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: WeeklyAttendanceChart(filter: selectedFilter),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Recent Absences
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.outlineVariant, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Absences',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const RecentAbsenceTile(
                    name: 'Marcus Chen',
                    shift: 'Shift A',
                    reason: 'Unexcused',
                    avatarUrl: null, // Add URL or use local initials
                    initials: 'MC',
                    actionIcon: Icons.call,
                  ),
                  const SizedBox(height: 8),
                  const RecentAbsenceTile(
                    name: 'Elena Rodriguez',
                    shift: 'Shift B',
                    reason: 'Sick Leave',
                    avatarUrl: null,
                    initials: 'ER',
                    actionIcon: Icons.chat_bubble_outline,
                  ),
                  const SizedBox(height: 8),
                  const RecentAbsenceTile(
                    name: 'James Buckley',
                    shift: 'Shift A',
                    reason: 'Late (30m)',
                    avatarUrl: null,
                    initials: 'JB',
                    actionIcon: Icons.call,
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AdminAllAbsencesScreen()),
                        );
                      },
                      child: Text(
                        'View All Absences',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Operations Status',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            // Salaries Menu
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminSalariesScreen()),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.request_quote_outlined, color: AppColors.primaryContainer),
                    const SizedBox(width: 16),
                    Text(
                      'Salaries',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Shift Overlap Menu
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminShiftOverlapScreen()),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.supervised_user_circle_outlined, color: AppColors.primaryContainer),
                    const SizedBox(width: 16),
                    Text(
                      'Shift Overlap',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Questions Menu
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AdminQuestionsScreen()),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.help_outline, color: AppColors.primaryContainer),
                    const SizedBox(width: 16),
                    Text(
                      'Questions',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _WeeklyFilterDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String?> onChanged;

  const _WeeklyFilterDropdown({
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.onSurfaceVariant),
          style: GoogleFonts.inter(
            fontSize: 12,
            color: AppColors.onSurfaceVariant,
          ),
          onChanged: onChanged,
          items: <String>['This Week', 'This Month', 'This Year']
              .map<DropdownMenuItem<String>>((String val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
        ),
      ),
    );
  }
}
