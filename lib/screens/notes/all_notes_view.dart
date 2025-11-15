import 'package:flutter/material.dart';

class AllNotesView extends StatelessWidget {
  const AllNotesView({Key? key}) : super(key: key);

  static const List<Map<String, String>> dummyNotes = [
    {
      'title': 'Product Management',
      'description': 'Roadmaps, planning and strategy notes.'
    },
    {
      'title': 'Meeting with Design Team',
      'description': 'UI/UX updates and workflow discussion.'
    },
    {
      'title': 'Shopping List',
      'description': 'Groceries and essentials to buy.'
    },
    {
      'title': 'Lecture Notes',
      'description': 'Important class highlights & topics.'
    },
    {
      'title': 'Idea – App Redesign',
      'description': 'Concept for next iteration UI update.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: dummyNotes.length,
      itemBuilder: (context, index) {
        final note = dummyNotes[index];
        return _NoteCard(
          title: note['title']!,
          description: note['description']!,
        );
      },
    );
  }
}

class _NoteCard extends StatelessWidget {
  final String title;
  final String description;

  const _NoteCard({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF007AFF)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
