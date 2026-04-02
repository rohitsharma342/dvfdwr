import 'package:flutter/material.dart';

class ProfileController extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }

  Future<bool> updateProfile({
    required String name,
    String? phone,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty) {
      _errorMessage = 'Name cannot be empty';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _successMessage = 'Profile updated successfully';
    _isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> updateProfilePhoto() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _successMessage = 'Profile photo updated successfully';
    _isLoading = false;
    notifyListeners();
    return true;
  }
}