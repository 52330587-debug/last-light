import 'package:flutter/material.dart';
import '../controllers/last_light_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = LastLightController();

  final Color gold = const Color(0xFFFFC857);
  final Color cardColor = const Color(0xFF172033);
  final Color background = const Color(0xFF0B1120);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Reusable card container
  Widget buildCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: children,
      ),
    );
  }

  // Battery dashboard
  Widget buildBatteryCard() {
    final bool lowBattery = controller.batteryPercentage <= 20;

    final Color batteryColor =
    lowBattery ? Colors.redAccent : gold;

    return buildCard([
      const Text('BATTERY REMAINING'),

      const SizedBox(height: 12),

      Text(
        '${controller.batteryPercentage.toStringAsFixed(0)}%',
        style: TextStyle(
          fontSize: 48,
          color: batteryColor,
          fontWeight: FontWeight.bold,
        ),
      ),

      LinearProgressIndicator(
        value: controller.batteryPercentage / 100,
        color: batteryColor,
        minHeight: 10,
      ),

      const SizedBox(height: 20),

      Text(
        '${controller.batteryWh.toStringAsFixed(0)} Wh remaining',
      ),

      Text(
        '${controller.totalWatts.toStringAsFixed(0)} W consumption',
      ),

      const SizedBox(height: 12),

      Text(
        controller.remainingHours.isInfinite
            ? 'Estimated battery life: No power usage'
            : 'Estimated battery life: '
            '${controller.remainingHours.toStringAsFixed(1)} hours',
        textAlign: TextAlign.center,
        style: TextStyle(color: gold),
      ),

      if (lowBattery && !controller.isFinished) ...[
        const SizedBox(height: 15),

        const Text(
          'WARNING: Low Battery!',
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ]);
  }

  // Simulation timer and control buttons
  Widget buildSimulationCard() {
    return buildCard([
      const Text('SURVIVAL TIME'),

      const SizedBox(height: 12),

      Text(
        '${controller.elapsedMinutes ~/ 60}h '
            '${controller.elapsedMinutes % 60}m / 8h',
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: gold,
        ),
      ),

      const SizedBox(height: 15),

      LinearProgressIndicator(
        value: controller.elapsedMinutes / 480,
        color: gold,
        minHeight: 8,
      ),

      const SizedBox(height: 20),

      Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 10,
        children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: Colors.black,
            ),
            onPressed: controller.isFinished
                ? null
                : controller.isRunning
                ? controller.pauseSimulation
                : controller.startSimulation,
            icon: Icon(
              controller.isRunning
                  ? Icons.pause
                  : Icons.play_arrow,
            ),
            label: Text(
              controller.isRunning ? 'Pause' : 'Start',
            ),
          ),

          OutlinedButton.icon(
            onPressed: controller.resetSimulation,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset'),
          ),
        ],
      ),
    ]);
  }

  // Emergency mode
  Widget buildEmergencyCard() {
    return buildCard([
      const Icon(
        Icons.warning_amber_rounded,
        color: Colors.orangeAccent,
        size: 35,
      ),

      const SizedBox(height: 10),

      const Text(
        'EMERGENCY MODE',
        style: TextStyle(
          color: Colors.orangeAccent,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 10),

      const Text(
        'Keep only essential appliances running: '
            'Lights, Wi-Fi and Refrigerator.',
        textAlign: TextAlign.center,
      ),

      const SizedBox(height: 15),

      FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.orangeAccent,
          foregroundColor: Colors.black,
        ),
        onPressed:
        controller.isFinished || controller.emergencyMode
            ? null
            : controller.enableEmergencyMode,
        icon: const Icon(Icons.bolt),
        label: Text(
          controller.emergencyMode
              ? 'Emergency Mode Active'
              : 'Activate Emergency Mode',
        ),
      ),
    ]);
  }

  // Winning or losing message
  Widget buildResultCard() {
    final bool won = controller.isWon;

    final Color resultColor =
    won ? Colors.greenAccent : Colors.redAccent;

    return buildCard([
      Icon(
        won ? Icons.emoji_events : Icons.battery_alert,
        color: resultColor,
        size: 60,
      ),

      const SizedBox(height: 15),

      Text(
        won ? 'YOU SURVIVED!' : 'GAME OVER',
        style: TextStyle(
          color: resultColor,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        won
            ? 'Congratulations! You survived the 8-hour blackout.'
            : 'Your battery ran out before the blackout ended.',
        textAlign: TextAlign.center,
      ),

      const SizedBox(height: 15),

      FilledButton.icon(
        onPressed: controller.resetSimulation,
        icon: const Icon(Icons.refresh),
        label: const Text('Play Again'),
      ),
    ]);
  }

  // Rooms and appliance switches
  Widget buildRoom(String room, IconData icon) {
    return Card(
      color: cardColor,
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          ListTile(
            leading: Icon(icon, color: gold),
            title: Text(
              room,
              style: TextStyle(
                color: gold,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(),

          for (int i = 0; i < controller.appliances.length; i++)
            if (controller.appliances[i].room == room)
              SwitchListTile(
                title: Text(controller.appliances[i].name),
                subtitle: Text(
                  '${controller.appliances[i].watts.toStringAsFixed(0)} W',
                ),
                value: controller.appliances[i].isOn,
                activeThumbColor: gold,
                onChanged: controller.isFinished
                    ? null
                    : (value) {
                  controller.toggleAppliance(i);
                },
              ),
        ],
      ),
    );
  }

  // Main application screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: background,
        centerTitle: true,
        title: Text(
          'LAST LIGHT',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
      ),

      body: ListenableBuilder(
        listenable: controller,
        builder: (context, child) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Icon(
                Icons.bolt,
                size: 70,
                color: gold,
              ),

              const Text(
                'The 8-Hour Survival Challenge',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              if (controller.isFinished) ...[
                buildResultCard(),
                const SizedBox(height: 20),
              ],

              buildBatteryCard(),

              const SizedBox(height: 20),

              buildSimulationCard(),

              const SizedBox(height: 20),

              buildEmergencyCard(),

              const SizedBox(height: 25),

              const Text(
                'YOUR APARTMENT',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              buildRoom('Living Room', Icons.weekend),
              buildRoom('Bedroom', Icons.bed),
              buildRoom('Kitchen', Icons.kitchen),
              buildRoom('Study', Icons.computer),
            ],
          );
        },
      ),
    );
  }
}