import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AttendancePage(),
  ));
}

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    int totalLectures = 60;
    int totalPresent = 52;
    int totalAbsent = totalLectures - totalPresent;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Details"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Container(
              width: 400,
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Attendance Summary',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _summaryBox(
                          context,
                          color: Colors.blue.shade50,
                          borderColor: Colors.blueAccent,
                          iconUrl: 'https://cdn-icons-png.flaticon.com/128/2643/2643368.png',
                          title: 'Lectures\n$totalLectures',
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LecturePage())),
                        ),
                      ),
                      Expanded(
                        child: _summaryBox(
                          context,
                          color: Colors.green.shade50,
                          borderColor: Colors.green,
                          iconUrl: 'https://cdn-icons-png.flaticon.com/128/6194/6194029.png',
                          title: 'Present\n$totalPresent',
                          titleColor: Colors.green,
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PresentPage())),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _summaryBox(
                          context,
                          color: Colors.red.shade50,
                          borderColor: Colors.red,
                          iconUrl: 'https://cdn-icons-png.flaticon.com/128/10293/10293918.png',
                          title: 'Absent\n$totalAbsent',
                          titleColor: Colors.red,
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AbsentPage())),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryBox(BuildContext context,
      {required Color color,
      required Color borderColor,
      required String iconUrl,
      required String title,
      Color titleColor = Colors.black,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 150,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(iconUrl, height: 40),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: titleColor),
            ),
          ],
        ),
      ),
    );
  }
}

class LecturePage extends StatelessWidget {
  const LecturePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> lectures = [
      {
        'subject': 'Ecommerce',
        'teacher': 'Mr. Rakesh Kumar',
        'time': '9:00 AM - 10:00 AM',
        'room': 'Room 101',
        'phone': '9876543210',
        'image': 'https://cdn-icons-png.flaticon.com/128/1162/1162456.png'
      },
      {
        'subject': 'Multimedia',
        'teacher': 'Mrs. Neha Sharma',
        'time': '10:00 AM - 11:00 AM',
        'room': 'Room 102',
        'phone': '9988776655',
        'image': 'https://cdn-icons-png.flaticon.com/128/10169/10169753.png'
      },
      {
        'subject': 'Numerical Method',
        'teacher': 'Ms. Anita Verma',
        'time': '11:15 AM - 12:15 PM',
        'room': 'Room 103',
        'phone': '9123456789',
        'image': 'https://cdn-icons-png.flaticon.com/128/5409/5409865.png'
      },
      {
        'subject': 'Machine Learning',
        'teacher': 'Mr. Rajesh Thakur',
        'time': '12:30 PM - 1:30 PM',
        'room': 'Room 104',
        'phone': '9012345678',
        'image': 'https://cdn-icons-png.flaticon.com/128/9940/9940450.png'
      },
      {
        'subject': 'Computer Networks',
        'teacher': 'Mr. Sandeep Rana',
        'time': '2:00 PM - 3:00 PM',
        'room': 'Lab 1',
        'phone': '9090909090',
        'image': 'https://cdn-icons-png.flaticon.com/128/3786/3786658.png'
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Lecture Details")),
      body: ListView.builder(
        itemCount: lectures.length,
        itemBuilder: (context, index) {
          final lecture = lectures[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(lecture['subject']!),
              subtitle: const Text("Tap to view details"),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    titlePadding: const EdgeInsets.all(0),
                    title: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(lecture['image']!),
                            radius: 30,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              lecture['subject']!,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("👨‍🏫 Teacher: ${lecture['teacher']!}"),
                        Text("🕒 Time: ${lecture['time']!}"),
                        Text("🏫 Room: ${lecture['room']!}"),
                        Text("📞 Phone: ${lecture['phone']!}"),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Close"),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class PresentPage extends StatelessWidget {
  const PresentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final students = ['Manan', 'Amit', 'Riya', 'Kunal', 'Priya', 'Siddharth'];

    return Scaffold(
      appBar: AppBar(title: const Text("Present Students")),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green),
            title: Text(students[index]),
          );
        },
      ),
    );
  }
}

class AbsentPage extends StatelessWidget {
  const AbsentPage({super.key});

  @override
  Widget build(BuildContext context) {
    final students = ['Anjali', 'Armaan', 'Mukesh', 'Divya', 'Vikram'];

    return Scaffold(
      appBar: AppBar(title: const Text("Absent Students")),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.cancel, color: Colors.red),
            title: Text(students[index]),
          );
        },
      ),
    );
  }
}