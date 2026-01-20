import 'package:flutter/material.dart';
import '../data/assignment_data.dart';
import '../routes/app_routes.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignments"),
        backgroundColor: Colors.red.shade800,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: assignmentsList.length,
        itemBuilder: (context, index) {
          final assignment = assignmentsList[index];
          return Card(
            child: ListTile(
              title: Text(assignment['title']),
              subtitle: Text("Course: ${assignment['course']}"),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.assignmentDetail,
                  arguments: assignment,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
