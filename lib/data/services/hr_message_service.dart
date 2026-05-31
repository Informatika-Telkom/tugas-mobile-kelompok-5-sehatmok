import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/hr_message_model.dart';

class HrMessageService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> sendMessageToHR({
    required String message,
    required String fromUserName,
    required String fromEmployeeId,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    await _firestore.collection('hr_messages').add({
      'fromUserId': uid,
      'fromUserName': fromUserName,
      'fromEmployeeId': fromEmployeeId,
      'message': message,
      'status': 'unread',
      'adminReply': null,
      'repliedAt': null,
      'createdAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  Future<List<HrMessageModel>> getMyMessages() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return [];
    return getMessagesForUser(uid);
  }

  Future<List<HrMessageModel>> getMessagesForUser(String userId) async {
    final query = await _firestore
        .collection('hr_messages')
        .where('fromUserId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();
    return query.docs
        .map((d) => HrMessageModel.fromFirestore(d.data(), d.id))
        .toList();
  }

  Future<List<HrMessageModel>> getAllMessages({
    String? statusFilter,
  }) async {
    Query query = _firestore
        .collection('hr_messages')
        .orderBy('createdAt', descending: true);
    if (statusFilter != null) {
      query = query.where('status', isEqualTo: statusFilter);
    }
    final result = await query.get();
    return result.docs
        .map((d) => HrMessageModel.fromFirestore(
              d.data() as Map<String, dynamic>,
              d.id,
            ))
        .toList();
  }

  Future<void> replyMessage(String messageId, String reply) async {
    await _firestore.collection('hr_messages').doc(messageId).update({
      'status': 'replied',
      'adminReply': reply,
      'repliedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  Future<void> markAsRead(String messageId) async {
    await _firestore
        .collection('hr_messages')
        .doc(messageId)
        .update({'status': 'read'});
  }
}
