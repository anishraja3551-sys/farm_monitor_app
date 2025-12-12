class DummyAuth {
  static bool login(String email, String pass) {
    return email.isNotEmpty && pass.isNotEmpty;
  }
}

class DummyData {
  static double currentTemperature = 30.8;

  static List<double> temperatureGraph = [
    28, 28.5, 29, 29.3, 29.8, 30.1, 30.8
  ];

  static List<String> history = [
    "30.1 °C at 10:00 AM",
    "29.8 °C at 09:00 AM",
    "29.5 °C at 08:00 AM",
    "29.0 °C at 07:00 AM",
  ];
}
