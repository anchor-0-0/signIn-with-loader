class FakeAuthService {
  Future<Map<String, dynamic>> signIn({
    required String username,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    if (username.trim().isEmpty || password.trim().isEmpty) {
      throw Exception('يرجى إدخال جميع البيانات');
    }

    if (password.trim().length < 4) {
      throw Exception('الرمز قصير جدًا');
    }

    return {
      'userId': 'U-00941',
      'username': username,
      'phone': '968506905',
      'email': '${username.toLowerCase()}@example.com',
    };
  }

  Future<void> signOut() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
  }
}
