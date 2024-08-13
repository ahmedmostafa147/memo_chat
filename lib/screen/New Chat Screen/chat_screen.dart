import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';
import 'package:go_router/go_router.dart';

class ChatNameScreen extends StatelessWidget {
  const ChatNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController chatNameController = TextEditingController();

    return BlocProvider(
      create: (context) => ChatNotesCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Add a New Chat'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: chatNameController,
                decoration: const InputDecoration(
                  labelText: 'Chat Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  final chatName = chatNameController.text;
                  if (chatName.isNotEmpty) {
                    context.read<ChatNotesCubit>().saveChat(chatName);
                    context.go('/chat/$chatName'); // Go to the WriteNotesScreen
                  }
                },
                child: const Text('Create Chat'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
