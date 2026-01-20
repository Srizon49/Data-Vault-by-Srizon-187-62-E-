import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  final List<String> aboutText = [
    "University Data App by Srizon",
    "Track courses and assignments",
    "Check completed credits and CGPA",
    "View profile information",
    "Colorful and user-friendly UI",
    "Guest mode for demo users",
    "Autofill login and register",
    "Regex validation for inputs",
    "Dashboard with profile, courses, assignments",
    "Educational app simulation",
  ];

  AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About App"), backgroundColor: Colors.teal),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal.shade100, Colors.teal.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: aboutText.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.check),
              title: Text(aboutText[index]),
            );
          },
        ),
      ),
    );
  }
}

