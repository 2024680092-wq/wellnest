
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = 'WellNest User';

  int waterIntake = 0;
  int waterGoal = 2000;

  int exerciseMinutes = 0;
  int exerciseGoal = 30;

  @override
  void initState() {
    super.initState();
    loadDashboardData();
  }

  // Load dashboard information
  Future<void> loadDashboardData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      userName = prefs.getString('userName') ?? 'WellNest User';
      waterIntake = prefs.getInt('waterIntake') ?? 0;
      waterGoal = prefs.getInt('waterGoal') ?? 2000;

      exerciseMinutes = prefs.getInt('exerciseMinutes') ?? 0;
      exerciseGoal = prefs.getInt('exerciseGoal') ?? 30;
    });
  }

  // Add exercise minutes
  Future<void> addExercise(int minutes) async {
    setState(() {
      exerciseMinutes += minutes;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('exerciseMinutes', exerciseMinutes);
  }

  // Reset exercise minutes
  Future<void> resetExercise() async {
    setState(() {
      exerciseMinutes = 0;
    });

    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt('exerciseMinutes', 0);
  }

  @override
  Widget build(BuildContext context) {
    double waterProgress =
    (waterIntake / waterGoal).clamp(0.0, 1.0);

    double exerciseProgress =
    (exerciseMinutes / exerciseGoal).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'WellNest',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              'Hello, $userName! 👋',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text('Take care of yourself today.'),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: const [
                    Text(
                      'Daily Motivation 🌿',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      '"Small steps every day lead to big changes."',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Your Daily Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Water summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.water_drop,
                          color: Colors.blue,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Text(
                          'Water Intake',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Text('$waterIntake ml / $waterGoal ml'),

                    const SizedBox(height: 12),

                    LinearProgressIndicator(
                      value: waterProgress,
                      minHeight: 10,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${(waterProgress * 100).toInt()}% completed',
                    ),
                  ],
                ),
              ),
            ),

            // Exercise summary
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.directions_run,
                          color: Colors.green,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Text(
                          'Exercise Tracker',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Text(
                      '$exerciseMinutes / $exerciseGoal minutes',
                    ),

                    const SizedBox(height: 12),

                    LinearProgressIndicator(
                      value: exerciseProgress,
                      minHeight: 10,
                      color: Colors.green,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${(exerciseProgress * 100).toInt()}% completed',
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Add Exercise',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => addExercise(10),
                            child: const Text('+ 10 min'),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => addExercise(20),
                            child: const Text('+ 20 min'),
                          ),
                        ),
                      ],
                    ),

                    Center(
                      child: TextButton.icon(
                        onPressed: resetExercise,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset Exercise'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
