import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart'; // For navigation
import '../../cubit/Notes/notes_cubit.dart';

class ChatNameScreen extends StatelessWidget {
  const ChatNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Chat'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Chat Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final chatName = _controller.text;
                if (chatName.isNotEmpty) {
                  // Navigate to WriteNotesScreen with the chat name
                  context.read<NotesCubit>().saveChatAndNote(chatName, "");
                  context.push('/chat', extra: chatName);
                }
              },
              child: const Text('Save Chat'),
            ),
          ],
        ),
      ),
    );
  }
}
