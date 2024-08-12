import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/screen/Home/widgets/custom_app_bar.dart';
import '../../cubit/Notes/notes_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotesCubit()..checkUserStatus(),
      child: BlocBuilder<NotesCubit, NotesState>(
        builder: (context, state) {
          if (state is NoteInitial || state is NoteLoading) {
            return const Scaffold(
              appBar: CustomAppBar(title: 'Notes'),
              body: Center(child: Text('Loading...')),
            );
          } else if (state is NoteLoaded ||
              state is NoteAdded ||
              state is NoteDeleted ||
              state is NoteUpdated) {
            return Scaffold(
              appBar: const CustomAppBar(title: 'Notes'),
              body: ListView.builder(
                itemCount: (state is NoteLoaded ||
                        state is NoteAdded ||
                        state is NoteDeleted ||
                        state is NoteUpdated)
                    ? (state as dynamic).notes.length
                    : 0,
                itemBuilder: (context, index) {
                  final notes =
                      (state as dynamic).notes; // Accessing notes list
                  return ListTile(
                    title: Text(notes[index]),
                    leading:
                        Icon(Icons.note, color: Theme.of(context).primaryColor),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        context.read<NotesCubit>().deleteNoteAt(index);
                      },
                    ),
                    onTap: () {
                      // Handle note tap if needed
                    },
                  );
                },
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  context.push("/create");
                },
                backgroundColor: Theme.of(context).primaryColor,
                elevation: 2.0,
                child: const Icon(Icons.add),
              ),
            );
          } else if (state is NoteError) {
            return Scaffold(
              appBar: const CustomAppBar(title: 'Notes'),
              body: Center(child: Text('Error: ${state.error}')),
            );
          } else {
            return const Scaffold(
              appBar: CustomAppBar(title: 'Notes'),
              body: Center(child: Text('Unknown State')),
            );
          }
        },
      ),
    );
  }
}
