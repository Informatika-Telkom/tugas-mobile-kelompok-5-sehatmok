import 'package:cloud_firestore/cloud_firestore.dart';

class HrMessageModel {
  final String id;
  final String fromUserId;
  final String fromUserName;
  final String fromEmployeeId;
  final String message;
  final String status;
  final String? adminReply;
  final DateTime? repliedAt;
  final DateTime createdAt;

  const HrMessageModel({
    required this.id,
    required this.fromUserId,
    required this.fromUserName,
    required this.fromEmployeeId,
    required this.message,
    this.status = 'unread',
    this.adminReply,
    this.repliedAt,
    required this.createdAt,
  });

  factory HrMessageModel.fromFirestore(Map<String, dynamic> data, String id) {
    return HrMessageModel(
      id: id,
      fromUserId: data['fromUserId'] ?? '',
      fromUserName: data['fromUserName'] ?? 'Employee',
      fromEmployeeId: data['fromEmployeeId'] ?? '',
      message: data['message'] ?? '',
      status: data['status'] ?? 'unread',
      adminReply: data['adminReply'],
      repliedAt: data['repliedAt'] != null
          ? (data['repliedAt'] as Timestamp).toDate()
          : null,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) {
      final hour = createdAt.hour > 12 ? createdAt.hour - 12 : createdAt.hour;
      final minute = createdAt.minute.toString().padLeft(2, '0');
      final period = createdAt.hour >= 12 ? 'PM' : 'AM';
      return '$hour:$minute $period';
    }
    if (diff.inDays == 1) return 'Yesterday';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${createdAt.day} ${months[createdAt.month - 1]}';
  }
}
