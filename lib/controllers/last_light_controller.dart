import 'package:flutter/foundation.dart';
import '../models/appliance.dart';

class LastLightController extends ChangeNotifier {
  final double batteryCapacity = 1600;
  double batteryWh = 1600;

  final List<Appliance> appliances = [
    Appliance(name: 'Lights', room: 'Bedroom', watts: 20),
    Appliance(name: 'Wi-Fi', room: 'Living Room', watts: 12),
    Appliance(name: 'Fan', room: 'Bedroom', watts: 60),
    Appliance(name: 'Laptop', room: 'Study', watts: 65),
    Appliance(name: 'TV', room: 'Living Room', watts: 100),
    Appliance(name: 'Refrigerator', room: 'Kitchen', watts: 150),
  ];

  double get totalWatts {
    double total = 0;

    for (Appliance appliance in appliances) {
      if (appliance.isOn) {
        total += appliance.watts;
      }
    }

    return total;
  }

  double get batteryPercentage {
    return (batteryWh / batteryCapacity) * 100;
  }

  double get remainingHours {
    if (totalWatts == 0) {
      return double.infinity;
    }

    return batteryWh / totalWatts;
  }

  void toggleAppliance(int index) {
    appliances[index].toggle();
    notifyListeners();
  }
}