import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  const CourseDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const CourseHome(),
    );
  }
}

class CourseHome extends StatefulWidget {
  const CourseHome({super.key});

  @override
  State<CourseHome> createState() => _CourseHomeState();
}

class _CourseHomeState extends State<CourseHome> {
  int _selectedIndex = 0; // bottom nav tab index
  String? _selectedCategory;
  double _scale = 1.0;

  final List<Map<String, dynamic>> _courses = const [
    {"name": "Mathematics", "instructor": "Dr. Smith", "icon": Icons.calculate},
    {"name": "Physics", "instructor": "Prof. Johnson", "icon": Icons.science},
    {"name": "Computer Science", "instructor": "Dr. Lee", "icon": Icons.computer},
    {"name": "Biology", "instructor": "Prof. Green", "icon": Icons.biotech},
    {"name": "Economics", "instructor": "Dr. Brown", "icon": Icons.attach_money},
  ];

  /// Build body based on selected tab
  Widget _buildBody() {
    if (_selectedIndex == 0) {
      return const Center(
        child: Text("Welcome to the Home Page", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      );
    } else if (_selectedIndex == 1) {
      // Course list
      return ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: _courses.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (context, i) {
          final c = _courses[i];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Icon(c["icon"] as IconData, size: 28),
              title: Text(c["name"] as String),
              subtitle: Text("Instructor: ${c["instructor"]}"),
            ),
          );
        },
      );
    } else {
      // Profile page with logout
      return Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.logout),
          label: const Text("Logout"),
          onPressed: () async {
            final shouldExit = await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text("Exit Confirmation"),
                content: const Text("Are you sure you want to exit the app?"),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("No")),
                  TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text("Yes")),
                ],
              ),
            );
            if (shouldExit == true) {
              try {
                SystemNavigator.pop(); // exits app on mobile
              } catch (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Exit not supported on this platform.")),
                );
              }
            }
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabNames = ["Home", "Courses", "Profile"];
    final activeTab = tabNames[_selectedIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Course Dashboard")),
      body: Column(
        children: [
          // Show active tab name
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: Text(
              activeTab,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          // Page content
          Expanded(child: _buildBody()),

          const SizedBox(height: 8),

          // d. Animated Action Button
          AnimatedScale(
            scale: _scale,
            duration: const Duration(milliseconds: 250),
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() => _scale = _scale == 1.0 ? 1.3 : 1.0);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Enroll button tapped")),
                );
              },
              icon: const Icon(Icons.school),
              label: const Text("Enroll in a course"),
            ),
          ),
          const SizedBox(height: 12),

          // e. Course Selection Dropdown
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(
                    labelText: "Select Category",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: "Science", child: Text("Science")),
                    DropdownMenuItem(value: "Arts", child: Text("Arts")),
                    DropdownMenuItem(value: "Technology", child: Text("Technology")),
                  ],
                  onChanged: (val) => setState(() => _selectedCategory = val),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Selected Category: ${_selectedCategory ?? 'None'}",
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // b. Bottom Navigation Tabs
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Courses"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
