import 'package:flutter/material.dart';
import '../data/faculty_data.dart';

class FacultyPage extends StatelessWidget {
  const FacultyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Faculty Members"),
        backgroundColor: Colors.green,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade100, Colors.green.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: FacultyData.faculties.length,
          itemBuilder: (context, index) {
            final dept = FacultyData.faculties[index];
            return Card(
              color: Colors.green.shade200,
              margin: const EdgeInsets.only(bottom: 16),
              child: ExpansionTile(
                title: Text(
                  dept["department"],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                children: dept["members"].map<Widget>((member) {
                  return ListTile(
                    title: Text(member["name"]),
                    subtitle: Text(
                      "${member["designation"]}\n${member["education"]}\nContact: ${member["contact"]}",
                    ),
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }
}

