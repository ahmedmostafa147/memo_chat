import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/Widget/custom_app_bar.dart';
import 'package:memo_chat/core/constant/all_images.dart';
import 'package:memo_chat/cubit/chats/chat_notes_cubit.dart';
import 'package:memo_chat/screen/Home/widgets/custom_app_bar.dart';
import 'package:memo_chat/screen/New%20Chat%20Screen/widget/chat_input_field.dart';
import 'package:memo_chat/screen/New%20Chat%20Screen/widget/floating_action.dart';

class ChatNameScreen extends StatelessWidget {
  const ChatNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController chatNameController = TextEditingController();

    return BlocProvider(
      create: (context) => ChatNotesCubit(),
      child: Scaffold(
        appBar: const CustomAppBarPublic(title: 'New Chat'),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(
                child: ChatNameInputField(controller: chatNameController),
              ),
              const SizedBox(height: 16.0),
            ],
          ),
        ),
        floatingActionButton: CustomFloatingActionButton(
          onPressed: () {
            context.read<ChatNotesCubit>().saveChat(chatNameController.text);
            context.push('/chat/${chatNameController.text}');
          },
          icon: Icons.check,
        ),
      ),
    );
  }
}
