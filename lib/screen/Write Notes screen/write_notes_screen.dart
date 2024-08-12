import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/Notes/notes_cubit.dart';

class WriteNotesScreen extends StatelessWidget {
  final String nameChat;

  const WriteNotesScreen({super.key, required this.nameChat});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _noteController = TextEditingController();
    final TextEditingController _chatNameController =
        TextEditingController(text: nameChat);

    return Scaffold(
      appBar: AppBar(
        title: Text(nameChat),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: _chatNameController,
              decoration: InputDecoration(
                labelText: 'Chat Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: TextField(
                controller: _noteController,
                decoration: InputDecoration(
                  labelText: 'Write a note...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () {
                final note = _noteController.text;
                final chatName = _chatNameController.text;
                if (note.isNotEmpty && chatName.isNotEmpty) {
                  context.read<NotesCubit>().saveChatAndNote(chatName, note);
                  _noteController.clear();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
