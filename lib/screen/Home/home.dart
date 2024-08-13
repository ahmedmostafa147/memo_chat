import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatNotesCubit()..loadChatAndNotes(null),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Your Chats'),
        ),
        body: BlocConsumer<ChatNotesCubit, ChatNotesState>(
          listener: (context, state) {
            if (state is ChatNotesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error: ${state.error}')));
            }
          },
          builder: (context, state) {
            if (state is ChatNotesLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ChatNotesLoaded) {
              final chats = state.chats;
              return ListView.builder(
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(chats[index]),
                    onTap: () {
                      context.go('/chat/${chats[index]}');
                    },
                  );
                },
              );
            } else {
              return const Center(child: Text('No Chats Available'));
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.go('/chat_name');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
