import 'package:flutter/material.dart';
import 'event_detail_screen.dart';

// Correct imports based on your folder structure
import '../notes/home_notes_screen.dart';       // Notes Home Screen
import '../../search_screen.dart';              // Search Screen (directly inside lib/)
import '../create_note_screen.dart';            // Create Note Screen

class EventViewScreen extends StatefulWidget {
  const EventViewScreen({Key? key}) : super(key: key);

  @override
  State<EventViewScreen> createState() => _EventViewScreenState();
}

class _EventViewScreenState extends State<EventViewScreen> {
  DateTime _selectedDate = DateTime.now();

  final Map<String, List<Map<String, String>>> _eventsByDate = {
    '2025-11-12': [
      {
        'title': 'Product Management',
        'description':
        'Review of previous action items.\nProduct development update.\nUser feedback & competitive analysis.\nRoadmap discussion.',
      },
    ],
    '2025-11-13': [
      {
        'title': 'Team Sync',
        'description':
        'Weekly stand-up meeting with dev team.\nDiscuss progress, blockers, next actions.',
      },
    ],
  };

  List<Map<String, String>> get _todayEvents {
    final key =
        '${_selectedDate.year.toString().padLeft(4, '0')}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
    return _eventsByDate[key] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    const Color blue = Color(0xFF007AFF);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,

      // -------------------- APP BAR --------------------
      appBar: AppBar(
        title: const Text(
          'Events',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      // -------------------- BODY --------------------
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  // ---------- SEARCH BAR ----------
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search for notes',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        icon: const Icon(Icons.notifications_none,
                            color: Colors.grey),
                        onPressed: () {},
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ---------- DATE SELECTOR (FIXED HEIGHT) ----------
                  SizedBox(
                    height: 90, // FIXED: prevents overflow
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 7,
                      itemBuilder: (context, index) {
                        final date = DateTime.now()
                            .add(Duration(days: index - 3));
                        final bool isSelected =
                            date.year == _selectedDate.year &&
                                date.month == _selectedDate.month &&
                                date.day == _selectedDate.day;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDate = date;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? blue : Colors.white,
                              border: Border.all(
                                color: isSelected
                                    ? blue
                                    : Colors.grey.shade300,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _weekdayAbbr(date.weekday),
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black54,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${date.day}',
                                  style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                      fontSize: 16),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _monthAbbr(date.month),
                                  style: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ---------- CATEGORY CHIPS ----------
                  Wrap(
                    spacing: 8,
                    children: const [
                      _CategoryChip(label: 'All'),
                      _CategoryChip(label: 'Important'),
                      _CategoryChip(label: 'Lecture notes'),
                      _CategoryChip(label: 'To-do lists'),
                      _CategoryChip(label: 'Shopping'),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ---------- EVENTS LIST ----------
                  if (_todayEvents.isEmpty) ...[
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Text("No events for selected date"),
                      ),
                    ),
                  ] else ...[
                    for (final ev in _todayEvents) ...[
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EventDetailScreen(
                                title: ev['title']!,
                                description: ev['description']!,
                              ),
                            ),
                          );
                        },
                        child: _EventCard(
                          title: ev['title']!,
                          description: ev['description']!,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ],

                  const SizedBox(height: 80), // for bottom nav
                ],
              ),
            ),
          ],
        ),
      ),

      // -------------------- FLOATING BUTTON --------------------
      floatingActionButton: FloatingActionButton(
        backgroundColor: blue,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),

      // -------------------- BOTTOM NAV --------------------
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        selectedItemColor: blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (_) => const HomeNotesScreen()));
          } else if (index == 2) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const SearchScreen()));
          } else if (index == 3) {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const CreateNoteScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.note_outlined), label: 'Notes'),
          BottomNavigationBarItem(
              icon: Icon(Icons.event_outlined), label: 'Event'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
              icon: Icon(Icons.edit_note), label: 'Create'),
        ],
      ),
    );
  }

  String _weekdayAbbr(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[weekday - 1];
  }

  String _monthAbbr(int month) {
    const names = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return names[month - 1];
  }
}

// -------------------- CATEGORY CHIP --------------------
class _CategoryChip extends StatelessWidget {
  final String label;
  const _CategoryChip({Key? key, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.grey.shade100,
    );
  }
}

// -------------------- EVENT CARD --------------------
class _EventCard extends StatelessWidget {
  final String title;
  final String description;

  const _EventCard({Key? key, required this.title, required this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFF007AFF), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(description,
              style:
              const TextStyle(fontSize: 14, color: Colors.black54)),
        ],
      ),
    );
  }
}
