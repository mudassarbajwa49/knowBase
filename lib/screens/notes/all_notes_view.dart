import 'package:flutter/material.dart';
import '../../services/firestore_service.dart';
import '../../services/firebase_auth_service.dart';

class AllNotesView extends StatelessWidget {
  const AllNotesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final FirestoreService firestoreService = FirestoreService();
    final FirebaseAuthService authService = FirebaseAuthService();
    final userId = authService.currentUser?.uid;

    if (userId == null) {
      return const Center(
        child: Text('Please login to view notes'),
      );
    }

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: firestoreService.streamCollection(
        collectionPath: 'notes',
        orderByField: 'createdAt',
        descending: true,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final allNotes = snapshot.data ?? [];
        
        // Filter notes by current user and not deleted
        final userNotes = allNotes.where((note) {
          return note['userId'] == userId && 
                 (note['isDeleted'] == false || note['isDeleted'] == null);
        }).toList();

        if (userNotes.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.note_outlined, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'No notes yet',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                SizedBox(height: 8),
                Text(
                  'Tap the Create button to add your first note',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: userNotes.length,
          itemBuilder: (context, index) {
            final note = userNotes[index];
            final createdAt = DateTime.tryParse(note['createdAt'] ?? '');
            final formattedDate = createdAt != null
                ? '${createdAt.day}/${createdAt.month}/${createdAt.year}'
                : 'Unknown date';

            return _NoteCard(
              title: note['title'] ?? 'Untitled',
              description: formattedDate,
              onTap: () {
                // TODO: Navigate to edit note screen
              },
              onDelete: () async {
                // Mark as deleted instead of actually deleting
                try {
                  await firestoreService.updateDocument(
                    collectionPath: 'notes',
                    documentId: note['id'],
                    data: {'isDeleted': true},
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Note moved to trash')),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error: $e')),
                  );
                }
              },
            );
          },
        );
      },
    );
  }
}

class _NoteCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _NoteCard({
    required this.title,
    required this.description,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF007AFF)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            description,
            style: const TextStyle(
              color: Colors.black54,
            ),
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
