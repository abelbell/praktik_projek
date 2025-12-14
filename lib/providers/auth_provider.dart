import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  // User details and authentication states
  User? _user;
  bool _isLoggedIn = false;
  bool _hasSeenOnboarding = false;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  bool get hasSeenOnboarding => _hasSeenOnboarding;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  // Initialize state and check for saved user data
  Future<void> checkInitialState() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final isLoggedIn = await _authService.isLoggedIn();
    if (isLoggedIn) {
      await loadUserProfile();
    }
    notifyListeners();
  }

  // Register a new user
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.register(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
    );

    _isLoading = false;
    if (result['success']) {
      _user = result['user'];
      _isLoggedIn = true;
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result['message'];
      _isLoggedIn = false;
      notifyListeners();
      return false;
    }
  }

  // Login an existing user
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await _authService.login(
      email: email,
      password: password,
    );

    _isLoading = false;
    if (result['success']) {
      _user = result['user'];
      _isLoggedIn = true;
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _errorMessage = result['message'];
      _isLoggedIn = false;
      notifyListeners();
      return false;
    }
  }

  // Logout the current user
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await _authService.logout();

    _user = null;
    _isLoggedIn = false;
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  // Load the user profile from the server or local storage
  Future<void> loadUserProfile() async {
    final result = await _authService.getProfile();

    if (result['success']) {
      _user = result['user'];
      _isLoggedIn = true;
      notifyListeners();
    } else {
      _user = null;
      _isLoggedIn = false;
      notifyListeners();
    }
  }

  // Mark onboarding as completed
  Future<void> completeOnboarding() async {
    _hasSeenOnboarding = true;
    notifyListeners();
  }
}
