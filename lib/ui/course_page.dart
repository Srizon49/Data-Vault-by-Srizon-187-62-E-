import 'package:flutter/material.dart';
import '../data/course_data.dart';

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Courses"),
        backgroundColor: Colors.teal,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.teal.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: FakeData.courses.length,
          itemBuilder: (context, index) {
            final course = FakeData.courses[index];

            final courseName = course['name'] ?? '';
            final courseCode = course['code'] ?? '';

            return Card(
              color: Colors.teal.shade200,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                title: Text(courseName),
                subtitle: Text("Code: $courseCode"),
                trailing: const Icon(Icons.add),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("$courseName added"),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
