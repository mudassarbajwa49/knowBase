import 'package:flutter/material.dart';

class HiddenView extends StatelessWidget {
  const HiddenView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        _NoteCard(title: 'Private Plans', description: 'Only for your eyes.'),
        _NoteCard(title: 'Secret Ideas', description: 'Brainstormed but hidden.'),
      ],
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
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(description, style: const TextStyle(color: Colors.black54)),
      ]),
    );
  }
}
