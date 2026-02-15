import 'package:flutter/material.dart';

class Five extends StatefulWidget {
  const Five({super.key});

  @override
  State<Five> createState() => _SemesterDropdownPageState();
}

class _SemesterDropdownPageState extends State<Five> {
  String? selectedSemester;

  final Map<String, List<Map<String, String>>> semesterSubjects = {
    'Semester 1': [
      {'name': 'Mathematics', 'code': 'SUB101'},
      {'name': 'Computer Fundamentals', 'code': 'SUB102'},
      {'name': 'C Programming', 'code': 'SUB103'},
      {'name': 'Digital Logic', 'code': 'SUB104'},
      {'name': 'Communication Skills', 'code': 'SUB105'},
    ],
    'Semester 2': [
      {'name': 'Data Structures', 'code': 'SUB201'},
      {'name': 'Web Technology', 'code': 'SUB202'},
      {'name': 'Discrete Mathematics', 'code': 'SUB203'},
      {'name': 'Office Automation', 'code':'SUB204'},
      {'name':  'Business Management', 'code':'SUB205'},
    ],
    'Semester 3': [
      {'name': 'Computer Networks', 'code': 'SUB301'},
      {'name': 'DBMS', 'code': 'SUB302'},
      {'name': 'Operating Systems', 'code': 'SUB303'},
      {'name' : 'Personal Management ', 'code':'SUB304'},
      {'name ':'Accounting', 'code':'SUB305'},
    ],
    'Semester 4': [
      {'name': 'Java Programming', 'code': 'SUB401'},
      {'name': 'Software Engineering', 'code': 'SUB402'},
      {'name': 'Numerical Methods', 'code': 'SUB403'},
      {'name': 'English', 'code':'SUB305'},
    ],
    'Semester 5': [
      {'name': 'Python Programming', 'code': 'SUB501'},
      {'name': 'Mobile App Development', 'code': 'SUB502'},
      {'name': 'Multimedia', 'code': 'SUB503'},
      {'name': 'Computer Network', 'code': 'SUB504'},
      {'name': 'Mathematics', 'code': 'SUB505'},
    ],
    'Semester 6': [
      {'name': 'AI & ML', 'code': 'SUB601'},
      {'name': 'Project Work', 'code': 'SUB602'},
      {'name': 'Ecommerce', 'code':'SUB603'},
      {'name ': 'ASP.net','code':'SUB604'},
      {'name' :'DTP', 'code':'SUB605'},
    ],
  };

  void _showSubjectDialog(Map<String, String> subject) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(subject['name']!),
          content: Text('Subject Code: ${subject['code']}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final semesters = semesterSubjects.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Semester"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome to the Student Portal",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Please select your current semester to proceed to the subject details.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Select the semester',
                border: OutlineInputBorder(),
              ),
              initialValue: selectedSemester,
              items: semesters
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (String? value) {
                setState(() => selectedSemester = value);
                
                
              },
            ),
            const SizedBox(height: 30),
            if (selectedSemester != null) ...[
              Text(
                "$selectedSemester Subjects",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: ListView.builder(
                  itemCount: semesterSubjects[selectedSemester]!.length,
                  itemBuilder: (context, index) {
                    final subject = semesterSubjects[selectedSemester]![index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.book, color: Colors.blueGrey),
                        title: Text(subject['name']!),
                        subtitle: Text('Subject Code: ${subject['code']}'),
                        onTap: () => _showSubjectDialog(subject),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
