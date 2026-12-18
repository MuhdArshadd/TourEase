class UserController {
  static final _accounts = <String, int>{
    'traveler@example.test': 2,
    'business@example.test': 1,
  };

  Future<int> loginUser(String email, String password) async {
    return _accounts[email.trim().toLowerCase()] ?? 0;
  }

  Future<bool> registerUser(
    String firstName,
    String lastName,
    String email,
    String password,
    int category,
    String question,
    String answer,
  ) async {
    final key = email.trim().toLowerCase();
    if (_accounts.containsKey(key)) return false;
    _accounts[key] = category;
    return true;
  }
}
