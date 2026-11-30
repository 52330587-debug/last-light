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

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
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

              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text('BATTERY REMAINING'),

                    const SizedBox(height: 12),

                    Text(
                      '${controller.batteryPercentage.toStringAsFixed(0)}%',
                      style: TextStyle(
                        fontSize: 48,
                        color: gold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    LinearProgressIndicator(
                      value: controller.batteryPercentage / 100,
                      color: gold,
                      minHeight: 10,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      '${controller.batteryWh.toStringAsFixed(0)} Wh remaining',
                    ),

                    Text(
                      '${controller.totalWatts.toStringAsFixed(0)} W consumption',
                    ),
                  ],
                ),
              ),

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