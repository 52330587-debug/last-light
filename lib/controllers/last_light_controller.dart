import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/appliance.dart';

class LastLightController extends ChangeNotifier {

  // Battery variables
  final double batteryCapacity = 1600;
  double batteryWh = 1600;

  // Simulation variables
  Timer? _timer;
  int elapsedMinutes = 0;
  bool emergencyMode = false;

  // List of appliances
  final List<Appliance> appliances = [
    Appliance(name: 'Lights', room: 'Bedroom', watts: 20),
    Appliance(name: 'Wi-Fi', room: 'Living Room', watts: 12),
    Appliance(name: 'Fan', room: 'Bedroom', watts: 60),
    Appliance(name: 'Laptop', room: 'Study', watts: 65),
    Appliance(name: 'TV', room: 'Living Room', watts: 100),
    Appliance(name: 'Refrigerator', room: 'Kitchen', watts: 150),
  ];

  // Check if the simulation is running
  bool get isRunning => _timer?.isActive ?? false;

  // Check if the game has finished
  bool get isFinished =>
      elapsedMinutes >= 480 || batteryWh <= 0;

  // Check if the player won
  bool get isWon =>
      elapsedMinutes >= 480 && batteryWh > 0;

  // Calculate total electricity consumption
  double get totalWatts {
    double total = 0;

    for (Appliance appliance in appliances) {
      if (appliance.isOn) {
        total += appliance.watts;
      }
    }

    return total;
  }

  // Calculate battery percentage
  double get batteryPercentage {
    return (batteryWh / batteryCapacity) * 100;
  }

  // Calculate remaining battery hours
  double get remainingHours {
    if (batteryWh <= 0) {
      return 0;
    }

    if (totalWatts == 0) {
      return double.infinity;
    }

    return batteryWh / totalWatts;
  }

  // Turn an appliance ON or OFF
  void toggleAppliance(int index) {
    if (isFinished) {
      return;
    }

    appliances[index].toggle();
    emergencyMode = false;

    notifyListeners();
  }

  // Start or resume the simulation
  void startSimulation() {
    if (isRunning || isFinished) {
      return;
    }

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        elapsedMinutes += 10;

        double energyUsed = totalWatts * (10 / 60);

        batteryWh = (batteryWh - energyUsed)
            .clamp(0.0, batteryCapacity)
            .toDouble();

        if (isFinished) {
          timer.cancel();
          _timer = null;
        }

        notifyListeners();
      },
    );

    notifyListeners();
  }

  // Pause the simulation
  void pauseSimulation() {
    _timer?.cancel();
    _timer = null;

    notifyListeners();
  }

  // Reset the simulation
  void resetSimulation() {
    _timer?.cancel();
    _timer = null;

    batteryWh = batteryCapacity;
    elapsedMinutes = 0;
    emergencyMode = false;

    for (Appliance appliance in appliances) {
      appliance.isOn = false;
    }

    notifyListeners();
  }

  // Activate emergency mode
  void enableEmergencyMode() {
    if (isFinished) {
      return;
    }

    emergencyMode = true;

    for (Appliance appliance in appliances) {
      appliance.isOn = [
        'Lights',
        'Wi-Fi',
        'Refrigerator',
      ].contains(appliance.name);
    }

    notifyListeners();
  }

  // Stop the timer when closing the controller
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}