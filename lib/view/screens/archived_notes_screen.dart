import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/note_provider.dart';
import '../widgets/note_tile.dart';

class ArchivedNotesScreen extends StatelessWidget {
  const ArchivedNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NoteProvider>();
    final theme = Theme.of(context);
    final archivedNotes = provider.archivedNotes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Archived Notes'),
      ),
      body: archivedNotes.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.archive_outlined,
                    size: 80,
                    color: theme.colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No archived notes',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: archivedNotes.length,
              itemBuilder: (context, index) {
                return NoteTile(note: archivedNotes[index]);
              },
            ),
    );
  }
}
