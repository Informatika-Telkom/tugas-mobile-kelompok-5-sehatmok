class UserModel {
  final String uid;
  final String employeeId;
  final String name;
  final String email;
  final String department;
  final String role;
  final String? photoUrl;
  final String? phone;
  final String? position;
  final String? joinDate;
  final String shift;

  const UserModel({
    required this.uid,
    required this.employeeId,
    required this.name,
    required this.email,
    required this.department,
    required this.role,
    this.photoUrl,
    this.phone,
    this.position,
    this.joinDate,
    this.shift = '08:00 - 17:00',
  });

  factory UserModel.fromFirestore(Map<String, dynamic> data, String uid) {
    return UserModel(
      uid: uid,
      employeeId: data['employeeId'] ?? '',
      name: data['name'] ?? 'Employee',
      email: data['email'] ?? '',
      department: data['department'] ?? '',
      role: data['role'] ?? 'employee',
      photoUrl: data['photoUrl'],
      phone: data['phone'],
      position: data['position'],
      joinDate: data['joinDate'],
      shift: data['shift'] ?? '08:00 - 17:00',
    );
  }

  Map<String, dynamic> toFirestore() => {
        'employeeId': employeeId,
        'name': name,
        'email': email,
        'department': department,
        'role': role,
        'photoUrl': photoUrl,
        'phone': phone,
        'position': position,
        'joinDate': joinDate,
        'shift': shift,
      };
}
