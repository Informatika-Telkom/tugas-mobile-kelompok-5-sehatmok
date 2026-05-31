import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/attendance_model.dart';

class AttendanceService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  Future<List<AttendanceModel>> getAttendanceHistory({
    int limit = 30,
  }) async {
    try {
      if (_uid == null) return [];
      final query = await _firestore
          .collection('attendance')
          .where('userId', isEqualTo: _uid)
          .orderBy('date', descending: true)
          .limit(limit)
          .get();
      return query.docs
          .map((doc) => AttendanceModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<Map<String, int>> getMonthlyStats() async {
    try {
      if (_uid == null) return {};
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      final query = await _firestore
          .collection('attendance')
          .where('userId', isEqualTo: _uid)
          .where(
            'date',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfMonth),
          )
          .get();
      final records = query.docs
          .map((d) => AttendanceModel.fromFirestore(d.data(), d.id))
          .toList();
      return {
        'present': records.where((r) => r.status != 'absent').length,
        'onTime': records.where((r) => r.status == 'on_time').length,
        'late': records.where((r) => r.status == 'late').length,
        'overtime': records.where((r) => r.status == 'overtime').length,
        'totalMinutes': records.fold<int>(
          0,
          (total, r) => total + (r.totalHours * 60).round(),
        ),
      };
    } catch (e) {
      return {'present': 0, 'onTime': 0, 'late': 0, 'overtime': 0};
    }
  }
}
