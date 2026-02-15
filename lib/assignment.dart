import 'package:flutter/material.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: const [
            Text(
              '📝 Upcoming Assignments',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

    
            AssignmentTile(
              subject: "Computer Networks",
              dueDate: "26 June 2025",
              status: "Pending",
            ),
            AssignmentTile(
              subject: "Multimedia Systems",
              dueDate: "24 June 2025",
              status: "Submitted",
            ),
            AssignmentTile(
              subject: "Operating Systems",
              dueDate: "28 June 2025",
              status: "Pending",
            ),
          ],
        ),
      ),
    );
  }
}

class AssignmentTile extends StatelessWidget {
  final String subject;
  final String dueDate;
  final String status;

  const AssignmentTile({
    super.key,
    required this.subject,
    required this.dueDate,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = status == "Submitted" ? Colors.green : Colors.red;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.assignment),
        title: Text(subject),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Due Date: $dueDate"),
            Text("Status: $status", style: TextStyle(color: statusColor)),
          ],
        ),
        trailing: TextButton(
          child: const Text("View"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AssignmentDetailPage(
                  subject: subject,
                  dueDate: dueDate,
                  status: status,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class AssignmentDetailPage extends StatelessWidget {
  final String subject;
  final String dueDate;
  final String status;

  const AssignmentDetailPage({
    super.key,
    required this.subject,
    required this.dueDate,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = status == "Submitted" ? Colors.green : Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment Details"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📘 Subject: $subject", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 12),
            Text("📅 Due Date: $dueDate", style: const TextStyle(fontSize: 20)),
            Text("📌 Status: $status", style: TextStyle(fontSize: 20, color: statusColor)),
            const SizedBox(height: 20),
            const Text(
              "📝 Instructions:",
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
            ),
            Padding(padding: EdgeInsetsGeometry.all(10)),
            const Text("• Submit before due date.",style: TextStyle(fontSize: 18),),
            Padding(padding: EdgeInsetsGeometry.all(10)),
            const Text("• Include your name and roll number.",style: TextStyle(fontSize: 18),),
            Padding(padding: EdgeInsetsGeometry.all(10)),
            const Text("• File must be in PDF format.",style: TextStyle(fontSize: 18),),
          ],
        ),
      ),
    );
  }
}
