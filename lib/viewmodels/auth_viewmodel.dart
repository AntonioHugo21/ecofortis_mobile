import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';

class AuthViewModel {

  final AuthService _authService =
      AuthService();

  Future<User?> login({

    required String email,
    required String password,

  }) async {

    try {

      return await _authService.login(

        email: email,
        password: password,

      );

    }

    catch (e) {

      rethrow;

    }

  }

  Future<User?> register({

    required String email,
    required String password,

  }) async {

    try {

      return await _authService.register(

        email: email,
        password: password,

      );

    }

    catch (e) {

      rethrow;

    }

  }

  Future<void> logout() async {

    try {

      await _authService.logout();

    }

    catch (e) {

      rethrow;

    }

  }

}