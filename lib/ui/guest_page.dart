import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class GuestPage extends StatelessWidget {
  const GuestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Guest Mode"),
        backgroundColor: Colors.grey,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey.shade200, Colors.grey.shade400],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: const Text("About App"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.aboutApp);
              },
            ),
            ListTile(
              title: const Text("View Notes (Login required)"),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login required to view notes")),
                );
              },
            ),
            ListTile(
              title: const Text("Contact Admin"),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Contact: admin@university.com")),
                );
              },
            ),
            ListTile(
              title: const Text("Faculty Members"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.faculty);
              },
            ),
            ListTile(
              title: const Text("Login"),
              onTap: () {
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
            ),
          ],
        ),
      ),
    );
  }
}
