
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController =
  TextEditingController(text: 'WellNest User');

  int waterGoal = 2000;
  int exerciseGoal = 30;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // Load saved profile
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      nameController.text =
          prefs.getString('userName') ?? 'WellNest User';

      waterGoal = prefs.getInt('waterGoal') ?? 2000;
      exerciseGoal = prefs.getInt('exerciseGoal') ?? 30;

      isLoading = false;
    });
  }

  // Save profile
  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('userName', nameController.text);
    await prefs.setInt('waterGoal', waterGoal);
    await prefs.setInt('exerciseGoal', exerciseGoal);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile saved successfully!'),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFF8EC5E8),
              child: Icon(
                Icons.person,
                size: 55,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'My Account',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daily Health Goals',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text('Water Intake Goal'),

                    Text('$waterGoal ml'),

                    Slider(
                      value: waterGoal.toDouble(),
                      min: 500,
                      max: 4000,
                      divisions: 14,
                      label: '$waterGoal ml',
                      onChanged: (value) {
                        setState(() {
                          waterGoal = value.toInt();
                        });
                      },
                    ),

                    const SizedBox(height: 15),

                    const Text('Exercise Goal'),

                    Text('$exerciseGoal minutes'),

                    Slider(
                      value: exerciseGoal.toDouble(),
                      min: 10,
                      max: 120,
                      divisions: 11,
                      label: '$exerciseGoal minutes',
                      onChanged: (value) {
                        setState(() {
                          exerciseGoal = value.toInt();
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: saveProfile,
              icon: const Icon(Icons.save),
              label: const Text('Save Profile'),
            ),
          ],
        ),
      ),
    );
  }
}
