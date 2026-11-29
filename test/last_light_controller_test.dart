import 'package:flutter_test/flutter_test.dart';
import 'package:last_light/controllers/last_light_controller.dart';

void main() {
  // Test 1: Initial battery
  test('Initial battery is full', () {
    final controller = LastLightController();

    expect(controller.batteryPercentage, 100);
    expect(controller.totalWatts, 0);

    controller.dispose();
  });

  // Test 2: Appliance consumption
  test('Turning on lights consumes 20 watts', () {
    final controller = LastLightController();

    controller.toggleAppliance(0);

    expect(controller.totalWatts, 20);

    controller.dispose();
  });

  // Test 3: Emergency mode
  test('Emergency mode activates essential appliances', () {
    final controller = LastLightController();

    controller.enableEmergencyMode();

    expect(controller.emergencyMode, true);
    expect(controller.totalWatts, 182);

    controller.dispose();
  });

  // Test 4: Reset simulation
  test('Reset restores the initial settings', () {
    final controller = LastLightController();

    controller.enableEmergencyMode();
    controller.resetSimulation();

    expect(controller.batteryPercentage, 100);
    expect(controller.totalWatts, 0);
    expect(controller.elapsedMinutes, 0);

    controller.dispose();
  });

  // Test 5: Start and pause
  testWidgets('Simulation starts and pauses', (tester) async {
    final controller = LastLightController();

    controller.toggleAppliance(0);
    controller.startSimulation();

    await tester.pump(const Duration(seconds: 1));

    expect(controller.elapsedMinutes, 10);
    expect(controller.batteryWh, lessThan(1600));

    controller.pauseSimulation();

    await tester.pump(const Duration(seconds: 5));

    expect(controller.elapsedMinutes, 10);

    controller.dispose();
  });

  // Test 6: Winning the challenge
  testWidgets('Player survives eight hours', (tester) async {
    final controller = LastLightController();

    controller.enableEmergencyMode();
    controller.startSimulation();

    await tester.pump(const Duration(seconds: 48));

    expect(controller.elapsedMinutes, 480);
    expect(controller.isFinished, true);
    expect(controller.isWon, true);

    controller.dispose();
  });

  // Test 7: Losing the challenge
  testWidgets('Player loses when battery runs out', (tester) async {
    final controller = LastLightController();

    for (int i = 0; i < controller.appliances.length; i++) {
      controller.toggleAppliance(i);
    }

    controller.startSimulation();

    await tester.pump(const Duration(seconds: 48));

    expect(controller.batteryWh, 0);
    expect(controller.isFinished, true);
    expect(controller.isWon, false);

    controller.dispose();
  });
}