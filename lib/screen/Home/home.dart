import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';
import 'package:memo_chat/screen/Home/widgets/all_chats.dart';
import 'package:memo_chat/screen/Home/widgets/custom_app_bar.dart';
import 'package:memo_chat/screen/Home/widgets/delete_dialog.dart';
import 'package:memo_chat/screen/Home/widgets/edit_dialog.dart';
import 'package:memo_chat/Widget/loading.dart';

import 'widgets/no_chats.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatNotesCubit()..loadChatAndNotes(null),
      child: Scaffold(
        appBar: const CustomAppBar(title: 'All Chats'),
        body: BlocConsumer<ChatNotesCubit, ChatNotesState>(
          listener: (context, state) {
            if (state is ChatNotesError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.error}')),
              );
            }
          },
          builder: (context, state) {
            if (state is ChatNotesLoading) {
              return const Loading();
            } else if (state is ChatNotesLoaded) {
              final chats = state.chats;
              if (chats.isEmpty) {
                return const NoChatsAvailable();
              } else {
                return ListView.builder(
                  itemCount: chats.length,
                  itemBuilder: (context, index) {
                    final chatName = chats[index];
                    final notes = state.notesMap[chatName] ?? [];
                    final lastNote =
                        notes.isNotEmpty ? notes.last : 'No notes yet';

                    return ChatListTile(
                      chatName: chatName,
                      lastNote: lastNote,
                      time: ChatNotesCubit().getLastNoteTime(
                          notes), // استدعاء الدالة التي تعيد الوقت
                      onEdit: () async {
                        final newChatName = await showEditChatDialog(
                          context: context,
                          oldChatName: chatName,
                        );
                        if (newChatName != null && newChatName.isNotEmpty) {
                          context
                              .read<ChatNotesCubit>()
                              .updateChatName(chatName, newChatName);
                        }
                      },
                      onDelete: () async {
                        final shouldDelete = await showDeleteConfirmationDialog(
                          context: context,
                          chatName: chatName,
                        );
                        if (shouldDelete == true) {
                          context.read<ChatNotesCubit>().deleteChat(chatName);
                        }
                      },
                      onTap: () {
                        context.push('/chat/$chatName');
                      },
                    );
                  },
                );
              }
            } else {
              return const NoChatsAvailable();
            }
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.push('/chatName');
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}
