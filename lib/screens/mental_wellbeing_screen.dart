
import 'package:flutter/material.dart';

class MentalWellbeingScreen extends StatelessWidget {
  const MentalWellbeingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mental Wellbeing',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Take Care of Your Mind 🌿',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Relax, recharge and focus on yourself.',
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(
                      Icons.air,
                      size: 40,
                      color: Colors.blue,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Breathing Exercise',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Take a slow breath in, hold it gently, '
                          'and slowly breathe out. Repeat a few times.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(
                      Icons.spa,
                      size: 40,
                      color: Colors.green,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Mindfulness',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Spend a few minutes focusing on the present '
                          'moment and noticing your surroundings.',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(
                      Icons.favorite,
                      size: 40,
                      color: Colors.pink,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Positive Reminder',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '"You do not have to be perfect. '
                          'Just keep making progress."',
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
