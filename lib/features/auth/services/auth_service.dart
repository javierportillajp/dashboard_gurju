class AuthService {

  static const String validUsername = 'GURJU';

  static const String validPassword =
      'Admin123';

  static bool login({

    required String username,

    required String password,

  }) {

    return username == validUsername &&
        password == validPassword;
  }
}