import 'package:flutter/material.dart';

import '../../data/models/attendance_model.dart';
import '../../data/services/attendance_service.dart';

class HistoryProvider extends ChangeNotifier {
  final _service = AttendanceService();

  List<AttendanceModel> _records = [];
  Map<String, int> _stats = {};
  bool _isLoading = false;
  int _selectedTab = 0;

  List<AttendanceModel> get records => _records;
  Map<String, int> get stats => _stats;
  bool get isLoading => _isLoading;
  int get selectedTab => _selectedTab;

  int get presentCount => _stats['present'] ?? 0;
  int get onTimeCount => _stats['onTime'] ?? 0;
  int get lateCount => _stats['late'] ?? 0;

  void setTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }

  Future<void> loadHistory() async {
    _isLoading = true;
    notifyListeners();
    try {
      _records = await _service.getAttendanceHistory();
      _stats = await _service.getMonthlyStats();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
