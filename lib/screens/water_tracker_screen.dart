
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  State<WaterTrackerScreen> createState() =>
      _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  int waterIntake = 0;
  int dailyGoal = 2000;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadWaterData();
  }

  // Load saved water intake and daily goal
  Future<void> loadWaterData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      waterIntake = prefs.getInt('waterIntake') ?? 0;
      dailyGoal = prefs.getInt('waterGoal') ?? 2000;
      isLoading = false;
    });
  }

  // Save water intake
  Future<void> saveWaterIntake() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('waterIntake', waterIntake);
  }

  // Add water
  void addWater(int amount) {
    setState(() {
      waterIntake += amount;
    });

    saveWaterIntake();
  }

  // Reset water intake
  void resetWater() {
    setState(() {
      waterIntake = 0;
    });

    saveWaterIntake();
  }

  @override
  Widget build(BuildContext context) {
    double progress =
    (waterIntake / dailyGoal).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Water Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'Daily Water Intake 💧',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Icon(
              Icons.water_drop,
              color: Colors.blue,
              size: 65,
            ),

            const SizedBox(height: 15),

            Text(
              '$waterIntake ml',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text('Daily Goal: $dailyGoal ml'),

            const SizedBox(height: 25),

            LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              borderRadius: BorderRadius.circular(10),
              backgroundColor: Colors.blue.shade100,
              color: Colors.blue,
            ),

            const SizedBox(height: 10),

            Text('${(progress * 100).toInt()}% completed'),

            const SizedBox(height: 35),

            const Text(
              'Add Water',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => addWater(250),
                    child: const Text('+ 250 ml'),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    onPressed: () => addWater(500),
                    child: const Text('+ 500 ml'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            TextButton.icon(
              onPressed: resetWater,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset Intake'),
            ),
          ],
        ),
      ),
    );
  }
}
