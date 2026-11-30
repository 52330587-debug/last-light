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
  final Color background = const Color(0xFF0B1120);
  final Color cardColor = const Color(0xFF172033);
  final Color muted = const Color(0xFF94A3B8);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Battery status color
  Color get batteryColor {
    if (controller.batteryPercentage <= 20) {
      return Colors.redAccent;
    } else if (controller.batteryPercentage <= 50) {
      return Colors.orangeAccent;
    }

    return Colors.greenAccent;
  }

  // Simulation status
  String get simulationStatus {
    if (controller.isFinished) {
      return 'FINISHED';
    } else if (controller.isRunning) {
      return 'RUNNING';
    } else if (controller.elapsedMinutes > 0) {
      return 'PAUSED';
    }

    return 'READY';
  }

  // Reusable card design
  Widget panel(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1B2940),
            cardColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFF334155),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  // Page introduction
  Widget buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BLACKOUT SIMULATOR',
          style: TextStyle(
            color: gold,
            fontSize: 12,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Survive the darkness.',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          'Manage your energy and survive 8 hours.',
          style: TextStyle(color: muted),
        ),
      ],
    );
  }

  // Battery dashboard
  Widget buildBatteryCard() {
    return panel([
      Text(
        'BATTERY REMAINING',
        style: TextStyle(
          color: muted,
          fontSize: 12,
          letterSpacing: 2,
        ),
      ),

      const SizedBox(height: 22),

      Row(
        children: [
          SizedBox(
            width: 105,
            height: 105,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 105,
                  height: 105,
                  child: CircularProgressIndicator(
                    value: controller.batteryPercentage / 100,
                    strokeWidth: 9,
                    color: batteryColor,
                    backgroundColor: const Color(0xFF334155),
                  ),
                ),

                Text(
                  '${controller.batteryPercentage.toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: batteryColor,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 22),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stored energy',
                  style: TextStyle(color: muted),
                ),

                Text(
                  '${controller.batteryWh.toStringAsFixed(0)} Wh',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Power consumption',
                  style: TextStyle(color: muted),
                ),

                Text(
                  '${controller.totalWatts.toStringAsFixed(0)} W',
                  style: TextStyle(
                    color: gold,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      const SizedBox(height: 22),

      const Divider(),

      Text(
        controller.remainingHours.isInfinite
            ? 'Estimated battery life: No power usage'
            : 'Estimated battery life: '
            '${controller.remainingHours.toStringAsFixed(1)} hours',
        style: TextStyle(color: gold),
        textAlign: TextAlign.center,
      ),

      if (controller.batteryPercentage <= 20 &&
          !controller.isFinished) ...[
        const SizedBox(height: 12),

        const Text(
          'WARNING: Battery critically low!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ]);
  }

  // Simulation timer and controls
  Widget buildSimulationCard() {
    return panel([
      Row(
        children: [
          const Expanded(
            child: Text(
              'SURVIVAL TIME',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: gold),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              simulationStatus,
              style: TextStyle(
                color: gold,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      const SizedBox(height: 20),

      Text(
        '${controller.elapsedMinutes ~/ 60}h '
            '${controller.elapsedMinutes % 60}m / 8h',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: gold,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 15),

      LinearProgressIndicator(
        value: controller.elapsedMinutes / 480,
        color: gold,
        minHeight: 8,
        backgroundColor: const Color(0xFF334155),
      ),

      const SizedBox(height: 20),

      Row(
        children: [
          Expanded(
            child: FilledButton.icon(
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
                controller.isRunning
                    ? 'Pause'
                    : controller.elapsedMinutes > 0
                    ? 'Resume'
                    : 'Start',
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: OutlinedButton.icon(
              onPressed: controller.resetSimulation,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
            ),
          ),
        ],
      ),
    ]);
  }

  // Emergency mode
  Widget buildEmergencyCard() {
    return panel([
      const Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.orangeAccent,
            size: 30,
          ),

          SizedBox(width: 12),

          Expanded(
            child: Text(
              'EMERGENCY MODE',
              style: TextStyle(
                fontSize: 18,
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      const SizedBox(height: 10),

      Text(
        'Keep essential appliances running and '
            'disable unnecessary devices.',
        style: TextStyle(color: muted),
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

  // Individual appliance icons
  IconData applianceIcon(String name) {
    switch (name) {
      case 'Lights':
        return Icons.lightbulb_outline;

      case 'Wi-Fi':
        return Icons.wifi;

      case 'Fan':
        return Icons.air;

      case 'Laptop':
        return Icons.laptop;

      case 'TV':
        return Icons.tv;

      case 'Refrigerator':
        return Icons.kitchen;

      default:
        return Icons.power;
    }
  }

  // Apartment room cards
  Widget buildRoom(String room, IconData icon) {
    return panel([
      Row(
        children: [
          Icon(icon, color: gold),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              room,
              style: TextStyle(
                color: gold,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),

      const Divider(),

      for (int i = 0; i < controller.appliances.length; i++)
        if (controller.appliances[i].room == room)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(
              applianceIcon(controller.appliances[i].name),
              color: controller.appliances[i].isOn
                  ? gold
                  : muted,
            ),
            title: Text(controller.appliances[i].name),
            subtitle: Text(
              '${controller.appliances[i].watts.toStringAsFixed(0)} W'
                  ' • ${controller.appliances[i].isOn ? "ON" : "OFF"}',
            ),
            value: controller.appliances[i].isOn,
            activeThumbColor: gold,
            onChanged: controller.isFinished
                ? null
                : (value) {
              controller.toggleAppliance(i);
            },
          ),
    ]);
  }

  // Victory or game-over card
  Widget buildResultCard() {
    final bool won = controller.isWon;

    final Color resultColor =
    won ? Colors.greenAccent : Colors.redAccent;

    return panel([
      Icon(
        won ? Icons.emoji_events : Icons.battery_alert,
        color: resultColor,
        size: 65,
      ),

      const SizedBox(height: 15),

      Text(
        won ? 'YOU SURVIVED!' : 'GAME OVER',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: resultColor,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        won
            ? 'You successfully survived the 8-hour blackout.'
            : 'Your battery ran out. Try managing your energy wisely.',
        textAlign: TextAlign.center,
      ),

      const SizedBox(height: 18),

      FilledButton.icon(
        onPressed: controller.resetSimulation,
        icon: const Icon(Icons.refresh),
        label: const Text('Play Again'),
      ),
    ]);
  }

  // Main screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        centerTitle: true,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bolt, color: gold),

            const SizedBox(width: 8),

            Text(
              'LAST LIGHT',
              style: TextStyle(
                color: gold,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
          ],
        ),
      ),

      body: ListenableBuilder(
        listenable: controller,
        builder: (context, child) {
          return ListView(
            padding: const EdgeInsets.all(18),
            children: [
              buildHeader(),

              const SizedBox(height: 22),

              if (controller.isFinished) ...[
                buildResultCard(),
                const SizedBox(height: 20),
              ],

              buildBatteryCard(),

              const SizedBox(height: 15),

              buildSimulationCard(),

              const SizedBox(height: 15),

              buildEmergencyCard(),

              const SizedBox(height: 25),

              const Text(
                'YOUR APARTMENT',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                'Control your appliances wisely.',
                style: TextStyle(color: muted),
              ),

              const SizedBox(height: 15),

              buildRoom('Living Room', Icons.weekend),

              const SizedBox(height: 12),

              buildRoom('Bedroom', Icons.bed),

              const SizedBox(height: 12),

              buildRoom('Kitchen', Icons.kitchen),

              const SizedBox(height: 12),

              buildRoom('Study', Icons.computer),

              const SizedBox(height: 20),

              Text(
                'LAST LIGHT • Energy Survival Simulator',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: muted,
                  fontSize: 11,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}