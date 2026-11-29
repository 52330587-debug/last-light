import 'package:flutter_test/flutter_test.dart';
import 'package:last_light/controllers/last_light_controller.dart';

void main() {
  test('Initial battery is full', () {
    final controller = LastLightController();

    expect(controller.batteryPercentage, 100);
    expect(controller.totalWatts, 0);

    controller.dispose();
  });

  test('Turning on lights consumes 20 watts', () {
    final controller = LastLightController();

    controller.toggleAppliance(0);

    expect(controller.totalWatts, 20);

    controller.dispose();
  });

  test('Emergency mode activates essential appliances', () {
    final controller = LastLightController();

    controller.enableEmergencyMode();

    expect(controller.emergencyMode, true);
    expect(controller.totalWatts, 182);

    controller.dispose();
  });

  test('Reset restores the initial settings', () {
    final controller = LastLightController();

    controller.enableEmergencyMode();
    controller.resetSimulation();

    expect(controller.batteryPercentage, 100);
    expect(controller.totalWatts, 0);
    expect(controller.elapsedMinutes, 0);

    controller.dispose();
  });
}