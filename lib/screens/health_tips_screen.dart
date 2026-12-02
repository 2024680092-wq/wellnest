
import 'package:flutter/material.dart';

class HealthTipsScreen extends StatefulWidget {
  const HealthTipsScreen({super.key});

  @override
  State<HealthTipsScreen> createState() =>
      _HealthTipsScreenState();
}

class _HealthTipsScreenState extends State<HealthTipsScreen> {
  String selectedCategory = 'All';
  String searchQuery = '';

  final TextEditingController searchController =
  TextEditingController();

  final List<Map<String, dynamic>> healthTips = [
    {
      'category': 'Nutrition',
      'title': 'Eat Balanced Meals',
      'description':
      'Include fruits, vegetables, protein and whole grains in your meals.',
      'icon': Icons.restaurant,
      'color': Colors.orange,
    },
    {
      'category': 'Nutrition',
      'title': 'Reduce Sugary Drinks',
      'description':
      'Choose water instead of sugary drinks whenever possible.',
      'icon': Icons.no_drinks,
      'color': Colors.orange,
    },
    {
      'category': 'Exercise',
      'title': 'Stay Active',
      'description':
      'Include regular physical activity in your daily routine.',
      'icon': Icons.fitness_center,
      'color': Colors.green,
    },
    {
      'category': 'Exercise',
      'title': 'Take Daily Walks',
      'description':
      'Walking regularly can help improve your overall fitness.',
      'icon': Icons.directions_walk,
      'color': Colors.green,
    },
    {
      'category': 'Hydration',
      'title': 'Drink Enough Water',
      'description':
      'Drink water regularly throughout the day to stay hydrated.',
      'icon': Icons.water_drop,
      'color': Colors.blue,
    },
    {
      'category': 'Hydration',
      'title': 'Carry a Water Bottle',
      'description':
      'Keep a water bottle nearby to remind yourself to drink water.',
      'icon': Icons.local_drink,
      'color': Colors.blue,
    },
    {
      'category': 'Mental Health',
      'title': 'Take a Break',
      'description':
      'Take time to relax and do activities that help you feel calm.',
      'icon': Icons.self_improvement,
      'color': Colors.purple,
    },
    {
      'category': 'Mental Health',
      'title': 'Get Enough Sleep',
      'description':
      'Maintain a regular sleep schedule to support your wellbeing.',
      'icon': Icons.bedtime,
      'color': Colors.purple,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    // Filter health tips by category and search keyword
    final filteredTips = healthTips.where((tip) {
      final matchesCategory = selectedCategory == 'All' ||
          tip['category'] == selectedCategory;

      final query = searchQuery.toLowerCase().trim();

      final matchesSearch =
          tip['title'].toString().toLowerCase().contains(query) ||
              tip['description'].toString().toLowerCase().contains(query) ||
              tip['category'].toString().toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Health Tips',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Wellbeing banner
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.health_and_safety,
                    size: 35,
                    color: Colors.blue,
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Improve Your Wellbeing 🌿',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'Discover simple tips to build a healthier lifestyle.',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search health tips...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();

                    setState(() {
                      searchQuery = '';
                    });
                  },
                )
                    : null,

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),

              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          // Category filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                'All',
                'Nutrition',
                'Exercise',
                'Hydration',
                'Mental Health',
              ].map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,

                    onSelected: (selected) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // Health tips list and empty state
          Expanded(
            child: filteredTips.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.search_off,
                    size: 60,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'No Health Tips Found',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Try another keyword or category.',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )

                : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: filteredTips.length,

              itemBuilder: (context, index) {
                final tip = filteredTips[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 15),

                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),

                    // Open health tip details
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(tip['title']),

                            content: Text(
                              '${tip['description']}\n\n'
                                  'Remember to practise this healthy habit '
                                  'regularly as part of your daily routine.',
                            ),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Close'),
                              ),
                            ],
                          );
                        },
                      );
                    },

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [
                          // Category icon
                          Icon(
                            tip['icon'] as IconData,
                            color: tip['color'] as Color,
                            size: 35,
                          ),

                          const SizedBox(width: 15),

                          // Health tip information
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [
                                Text(
                                  tip['category'],
                                  style: TextStyle(
                                    color: tip['color'] as Color,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  tip['title'],
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(tip['description']),

                                const SizedBox(height: 8),

                                const Text(
                                  'Tap to read more',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
