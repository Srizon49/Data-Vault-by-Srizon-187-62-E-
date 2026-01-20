import 'package:flutter/material.dart';
import '../data/course_data.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String studentName = "John Doe";
  final String studentID = "CSE12345";
  final double cgpa = 3.75;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.purple,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade100, Colors.purple.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.purple.shade400,
                child: const Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 16),

              Text(
                "Name: $studentName",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Text(
                "Student ID: $studentID",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),

              Text(
                "CGPA: $cgpa",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),
              const Text(
                "Current Courses:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              ...FakeData.currentCourses.map((course) {
                final name = course['name'] ?? '';
                final code = course['code'] ?? '';
                return ListTile(
                  leading: const Icon(Icons.book),
                  title: Text(name),
                  subtitle: Text("Course Code: $code"),
                );
              }).toList(),

              const SizedBox(height: 20),
              const Text(
                "Completed Credits: 90",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
