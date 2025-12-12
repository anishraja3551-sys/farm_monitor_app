class DummyAuth {
  static const String demoEmail = "test@farm.com";
  static const String demoPassword = "123456";

  static bool login(String email, String password) {
    return (email == demoEmail && password == demoPassword);
  }
}
