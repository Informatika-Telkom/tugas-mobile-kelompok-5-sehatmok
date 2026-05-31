import 'package:cloud_firestore/cloud_firestore.dart';

class LeaveRequestModel {
  final String id;
  final String userId;
  final String leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String status;
  final DateTime createdAt;

  const LeaveRequestModel({
    required this.id,
    required this.userId,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.status = 'pending',
    required this.createdAt,
  });

  int get totalDays => endDate.difference(startDate).inDays + 1;

  String get leaveTypeLabel {
    switch (leaveType) {
      case 'annual':
        return 'Annual Leave';
      case 'sick':
        return 'Sick Leave';
      case 'personal':
        return 'Personal Leave';
      case 'emergency':
        return 'Emergency Leave';
      default:
        return leaveType;
    }
  }

  Map<String, dynamic> toFirestore() => {
        'userId': userId,
        'leaveType': leaveType,
        'startDate': Timestamp.fromDate(startDate),
        'endDate': Timestamp.fromDate(endDate),
        'reason': reason,
        'status': status,
        'createdAt': Timestamp.fromDate(createdAt),
        'totalDays': totalDays,
      };
}
