class AuthService {
  Future<String?> signIn(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return 'guest_$email';
  }

  Future<String?> signUp(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return 'guest_$email';
  }

  Future<void> signOut() async {
    // Placeholder
  }
}