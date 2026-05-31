import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/user_service.dart';

class ProfileProvider extends ChangeNotifier {
  final _userService = UserService();
  final _authService = AuthService();

  UserModel? _user;
  bool _isLoading = false;
  String _errorMessage = '';

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  String get initials {
    if (_user == null || _user!.name.isEmpty) return '?';
    final parts = _user!.name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      _user = await _userService.getCurrentUserData();
      _errorMessage = '';
    } catch (e) {
      _errorMessage = 'Failed to load profile.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    required String name,
    required String phone,
    required String position,
    required String department,
  }) async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return false;
      await _userService.updateUserProfile(
        uid: uid,
        updates: {
          'name': name.trim(),
          'phone': phone.trim(),
          'position': position.trim(),
          'department': department.trim(),
        },
      );
      await loadProfile();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }
}
