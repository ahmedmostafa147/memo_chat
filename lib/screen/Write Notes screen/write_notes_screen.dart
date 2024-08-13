import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';

class WriteNotesScreen extends StatelessWidget {
  final String chatName;

  const WriteNotesScreen({super.key, required this.chatName});

  @override
  Widget build(BuildContext context) {
    final TextEditingController noteController = TextEditingController();

    return BlocProvider(
      create: (context) => ChatNotesCubit()..loadChatAndNotes(chatName),
      child: WillPopScope(
        onWillPop: () async {
          context.go('/');
          return false; // منع الرجوع الافتراضي
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(chatName),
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
                final notes = state.notes;
                return Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: notes.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: buildNoteContainer(notes[index], context),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: noteController,
                              decoration: const InputDecoration(
                                hintText: 'Get out everything on your mind...',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.send),
                            onPressed: () {
                              final note = noteController.text;
                              if (note.isNotEmpty) {
                                context
                                    .read<ChatNotesCubit>()
                                    .saveNote(note, chatName);
                                noteController.clear();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              } else {
                return const Center(child: Text('Unknown State'));
              }
            },
          ),
        ),
      ),
    );
  }

  Widget buildNoteContainer(String note, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(note),
    );
  }
}
