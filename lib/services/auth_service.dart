import 'package:my_app/models/user_model.dart';

class AuthService {
  Future<UserModel> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'u_001',
      name: 'John Doe',
      email: email,
      isGuest: false,
    );
  }

  Future<UserModel> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: 'u_002',
      name: name,
      email: email,
      isGuest: false,
    );
  }

  Future<UserModel> loginAsGuest() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return UserModel.guest();
  }
}
