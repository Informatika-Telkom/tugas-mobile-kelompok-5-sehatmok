import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';

class AdminSalariesScreen extends StatefulWidget {
  const AdminSalariesScreen({super.key});

  @override
  State<AdminSalariesScreen> createState() => _AdminSalariesScreenState();
}

class _AdminSalariesScreenState extends State<AdminSalariesScreen> {
  bool showPaid = false;

  // Dummy data
  final List<Map<String, dynamic>> _employees = [
    {'id': 1, 'name': 'John Doe', 'role': 'Barista', 'status': 'Unpaid', 'salary': 0},
    {'id': 2, 'name': 'Jane Smith', 'role': 'Cashier', 'status': 'Unpaid', 'salary': 0},
    {'id': 3, 'name': 'Michael Scott', 'role': 'Manager', 'status': 'Paid', 'salary': 5000000},
    {'id': 4, 'name': 'Jim Halpert', 'role': 'Sales', 'status': 'Paid', 'salary': 4500000},
  ];

  void _showSalaryDialog(Map<String, dynamic> employee) {
    final TextEditingController salaryController = TextEditingController(
      text: employee['salary'] > 0 ? employee['salary'].toString() : '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerLowest,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            'Input Salary - ${employee['name']}',
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              fontSize: 18,
            ),
          ),
          content: TextField(
            controller: salaryController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Salary Amount (Rp)',
              labelStyle: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.outlineVariant),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppColors.primaryContainer),
              ),
              prefixText: 'Rp ',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: GoogleFonts.inter(color: AppColors.error)),
            ),
            ElevatedButton(
              onPressed: () {
                final int? newSalary = int.tryParse(salaryController.text);
                if (newSalary != null) {
                  setState(() {
                    employee['salary'] = newSalary;
                    employee['status'] = 'Paid';
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Salary for ${employee['name']} updated successfully.')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryContainer,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('Save', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredEmployees = _employees
        .where((emp) => emp['status'] == (showPaid ? 'Paid' : 'Unpaid'))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Salaries',
          style: GoogleFonts.inter(
            color: AppColors.primaryContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surfaceContainerLowest,
        iconTheme: const IconThemeData(color: AppColors.primaryContainer),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter Toggle
          Container(
            color: AppColors.surfaceContainerLowest,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => showPaid = false),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !showPaid ? AppColors.primaryContainer : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: !showPaid ? AppColors.primaryContainer : AppColors.outlineVariant,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Unpaid',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color: !showPaid ? Colors.white : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => showPaid = true),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: showPaid ? AppColors.primaryContainer : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: showPaid ? AppColors.primaryContainer : AppColors.outlineVariant,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Paid',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color: showPaid ? Colors.white : AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Employee List
          Expanded(
            child: filteredEmployees.isEmpty
                ? Center(
                    child: Text(
                      'No employees found in this category.',
                      style: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredEmployees.length,
                    itemBuilder: (context, index) {
                      final emp = filteredEmployees[index];
                      return Card(
                        color: AppColors.surfaceContainerLowest,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: AppColors.outlineVariant),
                        ),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      emp['name'],
                                      style: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      emp['role'],
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                    if (showPaid) ...[
                                      const SizedBox(height: 8),
                                      Text(
                                        'Rp ${emp['salary']}',
                                        style: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ]
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              ElevatedButton(
                                onPressed: () => _showSalaryDialog(emp),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: showPaid 
                                      ? AppColors.surfaceVariant 
                                      : AppColors.primaryContainer,
                                  foregroundColor: showPaid 
                                      ? AppColors.onSurfaceVariant 
                                      : Colors.white,
                                  elevation: 0,
                                ),
                                child: Text(showPaid ? 'Edit' : 'Input Salary'),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
