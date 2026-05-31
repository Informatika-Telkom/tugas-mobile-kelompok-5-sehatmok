import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'notification_service.dart';

class LeaveService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> submitLeaveRequest({
    required String leaveType,
    required DateTime startDate,
    required DateTime endDate,
    required String reason,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');

    await _firestore.collection('leave_requests').add({
      'userId': uid,
      'leaveType': leaveType,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'reason': reason,
      'status': 'pending',
      'createdAt': Timestamp.fromDate(DateTime.now()),
      'totalDays': endDate.difference(startDate).inDays + 1,
    });

    final notifService = NotificationService();
    await notifService.createNotification(
      userId: uid,
      title: 'Leave Request Submitted',
      body: 'Your leave request has been submitted '
          'and is pending HR approval.',
      type: 'system',
    );
  }

  Future<void> approveLeaveRequest(String requestId) async {
    await _firestore
        .collection('leave_requests')
        .doc(requestId)
        .update({'status': 'approved'});

    final doc = await _firestore.collection('leave_requests').doc(requestId).get();
    final userId = doc.data()?['userId'] as String?;
    if (userId != null) {
      final notifService = NotificationService();
      await notifService.createNotification(
        userId: userId,
        title: 'Leave Request Approved ✓',
        body: 'Your leave request has been approved '
            'by HR management.',
        type: 'leave_approved',
      );
    }
  }

  Future<void> rejectLeaveRequest(
    String requestId,
    String rejectReason,
  ) async {
    await _firestore
        .collection('leave_requests')
        .doc(requestId)
        .update({'status': 'rejected'});

    final doc = await _firestore.collection('leave_requests').doc(requestId).get();
    final userId = doc.data()?['userId'] as String?;
    if (userId != null) {
      final notifService = NotificationService();
      await notifService.createNotification(
        userId: userId,
        title: 'Leave Request Rejected',
        body: 'Your leave request was not approved. '
            'Reason: $rejectReason',
        type: 'leave_rejected',
      );
    }
  }

  Future<List<Map<String, dynamic>>> getMyLeaveRequests() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return [];
    final query = await _firestore
        .collection('leave_requests')
        .where('userId', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .get();
    return query.docs.map((d) => {'id': d.id, ...d.data()}).toList();
  }
}
