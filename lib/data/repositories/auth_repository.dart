import 'package:greenie/data/models/officer_model.dart';
import 'package:greenie/data/models/user_model.dart';

class AuthRepository {
  Future<UserModel> userLogin({
    required String email,
    required String password,
  }) async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.length >= 6) {
      return UserModel(
        id: 'user123',
        firstName: 'John',
        lastName: 'Doe',
        email: email,
      );
    } else {
      throw 'Invalid credentials';
    }
  }

  Future<OfficerModel> officerLogin({
    required String email,
    required String password,
  }) async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.length >= 6) {
      return OfficerModel(
        id: 'officer456',
        name: 'Officer Jane',
        email: email,
      );
    } else {
      throw 'Invalid credentials';
    }
  }

  Future<UserModel> userSignUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.length >= 6) {
      return UserModel(
        id: 'user789',
        firstName: firstName,
        lastName: lastName,
        email: email,
      );
    } else {
      throw 'Sign up failed';
    }
  }

  Future<void> logout() async {
    // Mock API call
    await Future.delayed(const Duration(seconds: 1));
  }
}