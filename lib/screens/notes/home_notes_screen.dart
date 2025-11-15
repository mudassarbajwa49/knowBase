import 'package:flutter/material.dart';
import '../event/event_view_screen.dart';
import '../profile/profile_screen.dart';
import 'package:figma_to_flutter_app/search_screen.dart';
import '../create_note_screen.dart'; // ✅ Added
import 'all_notes_view.dart';
import 'favourites_view.dart';
import 'hidden_view.dart';
import 'trash_view.dart';

class HomeNotesScreen extends StatefulWidget {
  const HomeNotesScreen({Key? key}) : super(key: key);

  @override
  State<HomeNotesScreen> createState() => _HomeNotesScreenState();
}

enum NotesTab { all, favourites, hidden, trash }

class _HomeNotesScreenState extends State<HomeNotesScreen> {
  NotesTab? _selectedTab;

  Widget _getActiveView() {
    switch (_selectedTab) {
      case NotesTab.favourites:
        return const FavouritesView();
      case NotesTab.hidden:
        return const HiddenView();
      case NotesTab.trash:
        return const TrashView();
      case NotesTab.all:
      default:
        return const AllNotesView();
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color selectedColor = Color(0xFF007AFF);

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '1 November, 2025',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Notes',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.person_outline, size: 28, color: Colors.grey),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Search Field
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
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

              // Tabs
              Row(
                children: [
                  _buildTab("All Notes", NotesTab.all),
                  const SizedBox(width: 8),
                  _buildTab("Favourites", NotesTab.favourites),
                  const SizedBox(width: 8),
                  _buildTab("Hidden", NotesTab.hidden),
                  const SizedBox(width: 8),
                  _buildTab("Trash", NotesTab.trash),
                ],
              ),

              const SizedBox(height: 24),

              Expanded(child: _getActiveView()),
            ],
          ),
        ),
      ),

      // ✅ UPDATED BOTTOM NAVIGATION WITH CREATE NOTE
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: selectedColor,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context,
              MaterialPageRoute(builder: (_) => const EventViewScreen()),
            );
          } else if (index == 2) {
            Navigator.push(context,
              MaterialPageRoute(builder: (_) => const SearchScreen()),
            );
          } else if (index == 3) {
            Navigator.push(context,
              MaterialPageRoute(builder: (_) => const CreateNoteScreen()),
            );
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

  Widget _buildTab(String label, NotesTab tab) {
    final bool isSelected = _selectedTab == tab;
    const Color selectedColor = Color(0xFF007AFF);

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = tab;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? selectedColor : Colors.grey.shade300,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
