import 'package:flutter/material.dart';
import 'event_detail_screen.dart';
import 'event_edit_screen.dart'; // Make sure this file has the Quill Editor code I gave you

// Correct imports based on your folder structure
import '../notes/home_notes_screen.dart';
import '../../search_screen.dart';
import '../create_note_screen.dart';

class EventViewScreen extends StatefulWidget {
  const EventViewScreen({Key? key}) : super(key: key);

  @override
  State<EventViewScreen> createState() => _EventViewScreenState();
}

class _EventViewScreenState extends State<EventViewScreen> {
  DateTime _selectedDate = DateTime.now();

  // State to track if the dummy text area is selected
  bool _isTextSelected = false;

  // 1. Removed 'final' so we can update this text after editing
  String _dummyContent =
      "This is dummy text for the selected date.\n\n"
      "No events are scheduled for this day yet. "
      "You can select this text and click the edit button to add your own notes.";

  // 2. Removed 'final' to allow updates to the list
  Map<String, List<Map<String, String>>> _eventsByDate = {
    '2025-11-12': [
      {
        'title': 'Product Management',
        'description': 'Review of previous action items.\nProduct development update.',
      },
    ],
  };

  // Helper to get events for selected date
  List<Map<String, String>> get _todayEvents {
    final key = "${_selectedDate.year.toString().padLeft(4, '0')}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}";
    return _eventsByDate[key] ?? [];
  }

  Future<void> _selectDate(BuildContext context) async {
    const Color blue = Color(0xFF007AFF);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: blue),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _isTextSelected = false; // Reset selection when date changes
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color blue = Color(0xFF007AFF);

    return Scaffold(
      backgroundColor: Colors.white,

      // -------------------- APP BAR --------------------
      appBar: AppBar(
        title: const Text(
          'Events',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month_outlined, color: Colors.black87),
            onPressed: () => _selectDate(context),
          ),
        ],
      ),

      // -------------------- BODY --------------------
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                children: [
                  // Search Bar
                  TextField(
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

                  const SizedBox(height: 16),

                  // Date Selector (Horizontal Scroll)
                  SizedBox(
                    height: 90,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 14,
                      itemBuilder: (context, index) {
                        final date = DateTime.now().add(Duration(days: index - 3));
                        final bool isSelected =
                            date.year == _selectedDate.year &&
                                date.month == _selectedDate.month &&
                                date.day == _selectedDate.day;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedDate = date;
                              _isTextSelected = false; // Reset selection
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? blue : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? blue : Colors.grey.shade300,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _weekdayAbbr(date.weekday),
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black54,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${date.day}',
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : Colors.black87,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // -------------------------------------------------
                  // THE DUMMY TEXT AREA (SELECTABLE)
                  // -------------------------------------------------
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        // Toggle selection
                        _isTextSelected = !_isTextSelected;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _isTextSelected
                            ? blue.withOpacity(0.05)
                            : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _isTextSelected ? blue : Colors.grey.shade200,
                          width: _isTextSelected ? 2 : 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                              Icons.edit_note,
                              size: 40,
                              color: _isTextSelected ? blue : Colors.grey
                          ),
                          const SizedBox(height: 12),
                          Text(
                            // Show real event description OR dummy content
                            _todayEvents.isNotEmpty
                                ? _todayEvents.first['description']!
                                : _dummyContent,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: _isTextSelected ? blue : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),

      // -------------------- EDIT BUTTON --------------------
      floatingActionButton: FloatingActionButton(
        backgroundColor: blue,
        onPressed: () async { // 3. Added async here
          if (_isTextSelected) {
            // Determine what text to send to the editor
            String textToEdit = _todayEvents.isNotEmpty
                ? _todayEvents.first['description']!
                : _dummyContent;

            // 4. Wait for the result from the editor
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EventEditScreen(initialText: textToEdit),
              ),
            );

            // 5. Update the screen with the new text
            if (result != null && result is String) {
              setState(() {
                if (_todayEvents.isNotEmpty) {
                  // Update the specific event
                  _todayEvents.first['description'] = result;
                } else {
                  // Update the dummy content
                  _dummyContent = result;
                }

                // Show a success message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Note updated successfully!"),
                    duration: Duration(milliseconds: 800),
                  ),
                );
              });
            }
          } else {
            // Show prompt if nothing selected
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Please tap the text area to select it first"),
                duration: Duration(seconds: 1),
              ),
            );
          }
        },
        child: const Icon(Icons.edit, color: Colors.white),
      ),

      // -------------------- BOTTOM NAVIGATION --------------------
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        selectedItemColor: blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeNotesScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateNoteScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.note_outlined), label: 'Notes'),
          BottomNavigationBarItem(icon: Icon(Icons.event_outlined), label: 'Event'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Create'),
        ],
      ),
    );
  }

  String _weekdayAbbr(int weekday) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return names[weekday - 1];
  }
}