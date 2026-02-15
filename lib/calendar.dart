import 'package:flutter/material.dart';

class CalendarDetailsPage extends StatelessWidget {
  final DateTime selectedDate;

  const CalendarDetailsPage({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Date Details"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
          'Selected Date: ${selectedDate.toLocal()}'.split(' ')[0],
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
