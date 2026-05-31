import 'package:flutter/material.dart';

import '../../data/models/attendance_model.dart';
import '../../data/models/user_model.dart';
import '../../data/services/attendance_service.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/user_service.dart';

class DashboardProvider extends ChangeNotifier {
  final _userService = UserService();
  final _authService = AuthService();
  final _attendanceService = AttendanceService();

  UserModel? _user;
  Map<String, int> _monthlyStats = {};
  List<AttendanceModel> _recentActivity = [];
  bool _isLoading = false;
  bool _isClockedIn = false;
  String? _clockInTime;
  String _errorMessage = '';

  UserModel? get user => _user;
  Map<String, int> get monthlyStats => _monthlyStats;
  List<AttendanceModel> get recentActivity => _recentActivity;
  bool get isLoading => _isLoading;
  bool get isClockedIn => _isClockedIn;
  String? get clockInTime => _clockInTime;
  String get errorMessage => _errorMessage;

  int get presentCount => _monthlyStats['present'] ?? 0;
  int get lateCount => _monthlyStats['late'] ?? 0;
  int get overtimeCount => _monthlyStats['overtime'] ?? 0;

  double get totalWorkingHours {
    return (_monthlyStats['totalMinutes'] ?? 0) / 60.0;
  }

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await _userService.getCurrentUserData();
      final results = await Future.wait([
        _attendanceService.getMonthlyStats(),
        _attendanceService.getAttendanceHistory(limit: 3),
      ]);
      _monthlyStats = results[0] as Map<String, int>;
      _recentActivity = results[1] as List<AttendanceModel>;
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load dashboard data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void handleClockIn() {
    _isClockedIn = true;
    _clockInTime = _formatTime(DateTime.now());
    notifyListeners();
  }

  void handleClockOut() {
    _isClockedIn = false;
    _clockInTime = null;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
