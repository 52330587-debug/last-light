import 'package:flutter/material.dart';
import '../controllers/last_light_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final controller = LastLightController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        title: const Text(
          'LAST LIGHT',
          style: TextStyle(
            color: Color(0xFFFFC857),
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
        centerTitle: true,
      ),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, child) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Icon(
                Icons.bolt,
                size: 70,
                color: Color(0xFFFFC857),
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
                  color: const Color(0xFF172033),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text('BATTERY REMAINING'),

                    const SizedBox(height: 12),

                    Text(
                      '${controller.batteryPercentage.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 48,
                        color: Color(0xFFFFC857),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    LinearProgressIndicator(
                      value: controller.batteryPercentage / 100,
                      color: const Color(0xFFFFC857),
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
            ],
          );
        },
      ),
    );
  }
}