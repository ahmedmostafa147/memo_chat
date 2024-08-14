import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/Widget/custom_app_bar.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';
import 'package:memo_chat/screen/Write%20Notes%20screen/widget/custom_text_field_note.dart';
import 'package:memo_chat/screen/Write%20Notes%20screen/widget/note_message.dart';

class WriteNotesScreen extends StatelessWidget {
  final String chatName;

  const WriteNotesScreen({required this.chatName, super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.go('/allChats');
        return false;
      },
      child: Scaffold(
        appBar: CustomAppBarPublic(title: chatName),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatNotesCubit, ChatNotesState>(
                builder: (context, state) {
                  if (state is ChatNotesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is ChatNotesLoaded) {
                    final notes = state.notesMap[chatName] ?? [];
                    return ListView.builder(
                      itemCount: notes.length,
                      reverse: true,
                      itemBuilder: (context, index) {
                        return NoteMessage(message: notes[index]);
                      },
                    );
                  } else {
                    return const Center(child: Text('No notes found'));
                  }
                },
              ),
            ),
            _buildInputArea(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    final TextEditingController _controller = TextEditingController();

    return InputArea(
      controller: _controller,
      onSend: () {
        if (_controller.text.isNotEmpty) {
          context.read<ChatNotesCubit>().saveNote(_controller.text, chatName);
          _controller.clear();
        }
      },
    );
  }
}
