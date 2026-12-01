import 'package:flutter/material.dart';

import '../models/student.dart';

class InfoBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  const InfoBadge({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(text));
  }
}

class StudentCard extends StatelessWidget {
  final Student student;
  const StudentCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(student.fullName),
        subtitle: Text(student.filiere),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class StudentsList extends StatelessWidget {
  final List<Student> students;
  const StudentsList({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: students.length,
      itemBuilder: (context, index) => StudentCard(student: students[index]),
    );
  }
}

class StudentsGrid extends StatelessWidget {
  final List<Student> students;
  const StudentsGrid({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: students.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) => StudentCard(student: students[index]),
    );
  }
}
