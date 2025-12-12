import 'farm_data.dart';

class FarmDataService {
  List<FarmData> fetchFarmData() {
    DateTime today = DateTime.now();
    return List.generate(7, (index) {
      return FarmData(
        temperature: 28 + index * 0.5,
        ph: 7.5 + index * 0.1,
        oxygen: 6 + index * 0.2,
        date: today.subtract(Duration(days: 6 - index)),
      );
    });
  }
}
