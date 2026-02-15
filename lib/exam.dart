import 'package:flutter/material.dart';

class ExamsPage extends StatelessWidget {
  const ExamsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exams'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              '📅 Upcoming Exams',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Exam Tiles with Navigator
            ExamTile(
              subject: "Computer Networks",
              date: "25 June 2025",
              time: "10:00 AM",
              venue: "Room 204",
              context: context,
            ),
            ExamTile(
              subject: "Multimedia Systems",
              date: "27 June 2025",
              time: "1:00 PM",
              venue: "Room 202",
              context: context,
            ),
            ExamTile(
              subject: "Operating Systems",
              date: "29 June 2025",
              time: "10:00 AM",
              venue: "Lab 3",
              context: context,
            ),

            const SizedBox(height: 20),
            const Text(
              '📌 Exam Guidelines',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("• Arrive 30 minutes before the start time."),
            const Text("• Bring your Admit Card & College ID."),
            const Text("• Mobiles, smart watches are strictly prohibited."),
            const Text("• Follow COVID protocols if applicable."),
          ],
        ),
      ),
    );
  }
}

class ExamTile extends StatelessWidget {
  final String subject;
  final String date;
  final String time;
  final String venue;
  final BuildContext context;

  const ExamTile({
    super.key,
    required this.subject,
    required this.date,
    required this.time,
    required this.venue,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.book),
        title: Text(subject),
        subtitle: Text("Date: $date\nTime: $time\nVenue: $venue"),
        isThreeLine: true,
        trailing: TextButton(
          onPressed: () {
            Navigator.push(
              this.context,
              MaterialPageRoute(
                builder: (_) => ExamDetailPage(
                  subject: subject,
                  date: date,
                  time: time,
                  venue: venue,
                ),
              ),
            );
          },
          child: const Text("Details"),
        ),
      ),
    );
  }
}

class ExamDetailPage extends StatelessWidget {
  final String subject;
  final String date;
  final String time;
  final String venue;

  const ExamDetailPage({
    super.key,
    required this.subject,
    required this.date,
    required this.time,
    required this.venue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("📘 Subject: $subject", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text("🗓️ Date: $date", style: const TextStyle(fontSize: 16)),
            Text("⏰ Time: $time", style: const TextStyle(fontSize: 16)),
            Text("📍 Venue: $venue", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              "📝 Instructions:",
              style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),
            ),
            Padding(padding: EdgeInsetsGeometry.all(10)),

            const Text("• Reach the venue 30 minutes early.",style:TextStyle(fontSize: 18),),
            Padding(padding: EdgeInsetsGeometry.all(10),),
            const Text("• Carry your college ID and admit card.",style: TextStyle(fontSize: 18),),
          ],
        ),
      ),
    );
  }
}
