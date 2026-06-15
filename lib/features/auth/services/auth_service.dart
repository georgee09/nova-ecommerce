import 'dart:async';

class AuthService {
  Future<void> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (email.isEmpty || password.isEmpty) {
      throw const AuthException('Email and password are required.');
    }

    if (!email.contains('@')) {
      throw const AuthException('Enter a valid email address.');
    }

    if (password.length < 6) {
      throw const AuthException('Password must be at least 6 characters.');
    }
  }

  Future<void> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (name.isEmpty) {
      throw const AuthException('Name is required.');
    }

    if (email.isEmpty || password.isEmpty) {
      throw const AuthException('Email and password are required.');
    }

    if (!email.contains('@')) {
      throw const AuthException('Enter a valid email address.');
    }

    if (password.length < 6) {
      throw const AuthException('Password must be at least 6 characters.');
    }
  }

  Future<void> forgotPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (email.isEmpty) {
      throw const AuthException('Email is required.');
    }

    if (!email.contains('@')) {
      throw const AuthException('Enter a valid email address.');
    }
  }

  Future<void> verifyCode(String code) async {
    await Future.delayed(const Duration(milliseconds: 700));

    if (code.isEmpty) {
      throw const AuthException('Verification code is required.');
    }

    if (code.length != 5) {
      throw const AuthException('Enter the 5-digit verification code.');
    }
  }
}

class AuthException implements Exception {
  final String message;

  const AuthException(this.message);

  @override
  String toString() => message;
}
