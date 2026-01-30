class AuthService {
  static Future<bool> login(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  static Future<bool> register(String email, String password, String userType) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  static Future<void> logout() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
  }

  static Future<bool> resetPassword(String email) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}