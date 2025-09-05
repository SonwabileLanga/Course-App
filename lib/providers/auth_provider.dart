import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String id;
  final String email;
  final String displayName;
  final bool emailVerified;

  User({
    required this.id,
    required this.email,
    required this.displayName,
    this.emailVerified = true,
  });
}

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String _errorMessage = '';

  User? get user => _user;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _init();
  }

  Future<void> _init() async {
    _isLoading = true;
    notifyListeners();

    // Check for saved authentication state
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final userEmail = prefs.getString('userEmail');
    final userName = prefs.getString('userName');
    final userId = prefs.getString('userId');

    if (isLoggedIn && userEmail != null && userName != null && userId != null) {
      _user = User(
        id: userId,
        email: userEmail,
        displayName: userName,
        emailVerified: true,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> signInWithEmail(String email, String password) async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Simple validation for demo purposes
      if (email == 'demo@example.com' && password == 'password123') {
        _user = User(
          id: 'demo_user_123',
          email: email,
          displayName: 'Demo User',
          emailVerified: true,
        );
        await _saveAuthState(true);
        return true;
      } else if (email == 'admin@example.com' && password == 'admin123') {
        _user = User(
          id: 'admin_user_456',
          email: email,
          displayName: 'Admin User',
          emailVerified: true,
        );
        await _saveAuthState(true);
        return true;
      } else {
        _errorMessage = 'Invalid email or password. Try demo@example.com / password123';
        return false;
      }
    } catch (e) {
      _errorMessage = 'An unexpected error occurred. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signUpWithEmail(String email, String password, String name) async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Simple validation for demo purposes
      if (email.isNotEmpty && password.length >= 6 && name.isNotEmpty) {
        _user = User(
          id: 'user_${DateTime.now().millisecondsSinceEpoch}',
          email: email,
          displayName: name,
          emailVerified: true,
        );
        await _saveAuthState(true);
        return true;
      } else {
        _errorMessage = 'Please fill in all fields correctly. Password must be at least 6 characters.';
        return false;
      }
    } catch (e) {
      _errorMessage = 'An unexpected error occurred. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock Google sign-in for demo
      _user = User(
        id: 'google_user_${DateTime.now().millisecondsSinceEpoch}',
        email: 'user@gmail.com',
        displayName: 'Google User',
        emailVerified: true,
      );
      await _saveAuthState(true);
      return true;
    } catch (e) {
      _errorMessage = 'Google sign-in failed. Please try again.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      _user = null;
      await _saveAuthState(false);
    } catch (e) {
      _errorMessage = 'Sign out failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();

      // Simulate API delay
      await Future.delayed(const Duration(seconds: 1));

      // Mock password reset
      if (email.isNotEmpty) {
        _errorMessage = ''; // Success
      } else {
        _errorMessage = 'Please enter a valid email address.';
      }
    } catch (e) {
      _errorMessage = 'Password reset failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveAuthState(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', isLoggedIn);
    
    if (_user != null) {
      await prefs.setString('userEmail', _user!.email);
      await prefs.setString('userName', _user!.displayName);
      await prefs.setString('userId', _user!.id);
    } else {
      await prefs.remove('userEmail');
      await prefs.remove('userName');
      await prefs.remove('userId');
    }
  }

  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}
