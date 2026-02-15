import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

import 'assignment.dart';
import 'setting.dart';
import 'profile.dart';
import 'semester.dart';
import 'attancedance.dart';
import 'exam.dart';
import 'main.dart';

class CalendarPage extends StatelessWidget {
  final DateTime selectedDate;

  const CalendarPage({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Selected Date")),
      body: Center(child: Text("Selected date: ${selectedDate.toLocal()}")),
    );
  }
}

class Third extends StatefulWidget {
  const Third({super.key});

  @override
  State<Third> createState() => _ThirdState();
}

class _ThirdState extends State<Third> {
  int _selectedIndex = 1;
  bool isDailyView = true;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final Map<DateTime, List<String>> _events = {
    DateTime(2025, 1, 26): ['Republic Day Celebration'],
    DateTime(2025, 2, 20): ['Sports Day'],
    DateTime(2025, 3, 10): ['Navrang Cultural Fest'],
    DateTime(2025, 6, 21): ['International Yoga Day'],
    DateTime(2025, 8, 15): ['Independence Day Function'],
  };

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget content;

    switch (_selectedIndex) {
      case 0:
        content = const ProfilePage();
        break;
      case 1:
        content = homeDashboard();
        break;
      case 2:
        content = const SettingsPage();
        break;
      case 3:
        content = calendarView();
        break;
      default:
        content = homeDashboard();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Manan Pathania'),
              accountEmail: Text('manan@example.com'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://cdn-icons-png.flaticon.com/128/2810/2810693.png',
                ),
              ),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () {
                setState(() => _selectedIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                setState(() => _selectedIndex = 2);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MyApp()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: content,
      bottomNavigationBar: Material(
        elevation: 10,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Calendar'),
          ],
        ),
      ),
    );
  }

  Widget homeDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Welcome Manan Pathania 👋',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'BCA 3rd Semester | Roll No: 2304019',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              cardBox(
                iconUrl: 'https://cdn-icons-png.flaticon.com/128/3082/3082693.png',
                title: 'Semester',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const Five()));
                },
              ),
              const SizedBox(width: 5),
              cardBox(
                iconUrl: 'https://cdn-icons-png.flaticon.com/128/942/942748.png',
                title: 'Attendance',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AttendancePage()));
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              cardBox(
                iconUrl: 'https://cdn-icons-png.flaticon.com/128/207/207190.png',
                title: 'Exams',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ExamsPage()));
                },
              ),
              const SizedBox(width: 5),
              cardBox(
                iconUrl: 'https://cdn-icons-png.flaticon.com/128/5842/5842026.png',
                title: 'Assignments',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AssignmentsPage()));
                },
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              cardBox(
                iconUrl: 'https://cdn-icons-png.flaticon.com/128/17791/17791871.png',
                title: 'Assessment',
                onTap: () {
                
                },
              ),
             
            ],
          ),
        ],
      ),
    );
  }

  Widget calendarView() {
    return Column(
      children: [
        const SizedBox(height: 20),
        ToggleButtons(
          borderRadius: BorderRadius.circular(10),
          isSelected: [isDailyView, !isDailyView],
          selectedColor: Colors.white,
          fillColor: Colors.blue,
          color: Colors.black,
          children: const [
            Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Daily')),
            Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text('Monthly')),
          ],
          onPressed: (index) {
            setState(() {
              isDailyView = index == 0;
            });
          },
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Column(
            children: [
              TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                calendarFormat: CalendarFormat.month,
                eventLoader: (day) {
                  final key = DateTime(day.year, day.month, day.day); // normalize
                  return _events[key] ?? [];
                },
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Builder(
                  builder: (_) {
                    if (isDailyView) {
                      final events = _events[_selectedDay ?? DateTime.now()] ?? [];
                      return events.isNotEmpty
                          ? ListView(
                              children: events
                                  .map((e) => ListTile(
                                        leading: const Icon(Icons.event),
                                        title: Text(e),
                                      ))
                                  .toList(),
                            )
                          : const Center(child: Text("No events for this day."));
                    } else {
                      final currentMonth = _focusedDay.month;
                      final currentYear = _focusedDay.year;

                      final monthEvents = _events.entries
                          .where((entry) =>
                              entry.key.month == currentMonth &&
                              entry.key.year == currentYear)
                          .expand((entry) => entry.value.map((e) => {
                                "date": entry.key,
                                "event": e,
                              }))
                          .toList();

                      return monthEvents.isNotEmpty
                          ? ListView.builder(
                              itemCount: monthEvents.length,
                              itemBuilder: (_, index) {
                                final item = monthEvents[index];
                                return ListTile(
                                  leading: const Icon(Icons.event_note),
                                  title: Text(item['event'] as String),
                                  subtitle: Text(
                                    "Date: ${(item['date'] as DateTime).day}-${(item['date'] as DateTime).month}-${(item['date'] as DateTime).year}",
                                  ),
                                );
                              },
                            )
                          : const Center(child: Text("No events this month."));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget cardBox({
    required String iconUrl,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 150,
        height: 190,
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(iconUrl, width: 80, height: 80),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
