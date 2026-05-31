import 'package:cloud_firestore/cloud_firestore.dart';

class AttendanceModel {
  final String id;
  final String userId;
  final DateTime date;
  final DateTime? clockIn;
  final DateTime? clockOut;
  final String status;
  final int lateMinutes;
  final double totalHours;
  final String? selfieUrl;
  final String? location;

  const AttendanceModel({
    required this.id,
    required this.userId,
    required this.date,
    this.clockIn,
    this.clockOut,
    required this.status,
    this.lateMinutes = 0,
    this.totalHours = 0,
    this.selfieUrl,
    this.location,
  });

  factory AttendanceModel.fromFirestore(
    Map<String, dynamic> data,
    String id,
  ) {
    return AttendanceModel(
      id: id,
      userId: data['userId'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      clockIn: data['clockIn'] != null
          ? (data['clockIn'] as Timestamp).toDate()
          : null,
      clockOut: data['clockOut'] != null
          ? (data['clockOut'] as Timestamp).toDate()
          : null,
      status: data['status'] ?? 'absent',
      lateMinutes: data['lateMinutes'] ?? 0,
      totalHours: (data['totalHours'] ?? 0).toDouble(),
      selfieUrl: data['selfieUrl'],
      location: data['location'],
    );
  }

  String get formattedClockIn {
    if (clockIn == null) return '--:--';
    final h = clockIn!.hour.toString().padLeft(2, '0');
    final m = clockIn!.minute.toString().padLeft(2, '0');
    return '$h:$m AM';
  }

  String get formattedClockOut {
    if (clockOut == null) return '--:--';
    final h = clockOut!.hour > 12
        ? (clockOut!.hour - 12).toString().padLeft(2, '0')
        : clockOut!.hour.toString().padLeft(2, '0');
    final m = clockOut!.minute.toString().padLeft(2, '0');
    final ampm = clockOut!.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }

  String get formattedTotalHours {
    if (totalHours == 0) return '0h';
    final h = totalHours.floor();
    final m = ((totalHours - h) * 60).round();
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  String get formattedDate {
    final months = [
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
    return '${months[date.month - 1]} ${date.day}';
  }

  String get dayName {
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[date.weekday - 1];
  }
}
