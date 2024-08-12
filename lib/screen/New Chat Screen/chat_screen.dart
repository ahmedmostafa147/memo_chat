import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/chats/chats_cubit.dart';

class ChatNameScreen extends StatelessWidget {
  const ChatNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Chat'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Chat Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final chatName = controller.text;
          if (chatName.isNotEmpty) {
            context.read<ChatCubit>().saveChat(chatName);
            context.push('/writeNote', extra: chatName);
          }
        },
        child: const Icon(Icons.check),
      ),
    );
  }
}
