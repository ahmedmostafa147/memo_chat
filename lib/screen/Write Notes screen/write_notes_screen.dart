import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/notes/notes_cubit.dart';

class WriteNotesScreen extends StatelessWidget {
  final String nameChat;

  const WriteNotesScreen({super.key, required this.nameChat});

  @override
  Widget build(BuildContext context) {
    final TextEditingController noteController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(nameChat),
      ),
      body: BlocProvider(
        create: (context) => NotesCubit()..checkUserStatus(nameChat),
        child: BlocConsumer<NotesCubit, NotesState>(
          listener: (context, state) {
            if (state is NoteAdded || state is NoteDeleted || state is NoteError) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Notes Updated')));
            }
          },
          builder: (context, state) {
            if (state is NoteLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is NoteLoaded) {
              final notes = state.notes;
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];
                        return ListTile(
                          title: buildNoteContainer(note, context, index),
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
                              context.read<NotesCubit>().saveNote(note, nameChat);
                              noteController.clear();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else if (state is NoteError) {
              return Center(child: Text('Error: ${state.error}'));
            } else {
              return const Center(child: Text('Unknown State'));
            }
          },
        ),
      ),
    );
  }

  Widget buildNoteContainer(String note, BuildContext context, int index) {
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
