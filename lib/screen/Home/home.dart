import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:memo_chat/cubit/chats/chats_cubit.dart';
import 'package:memo_chat/screen/Home/widgets/custom_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit()..checkUserStatus(),
      child: BlocConsumer<ChatCubit, ChatsState>(
        listener: (context, state) {
          if (state is ChatAdded) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Chat added successfully')));
          } else if (state is ChatUpdated) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Chat updated successfully')));
          } else if (state is ChatDeleted) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Chat deleted successfully')));
          } else if (state is ChatError) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Error: ${state.error}')));
          }
        },
        builder: (context, state) {
          if (state is ChatInitial || state is ChatLoading) {
            return _buildLoadingScreen();
          } else if (state is ChatLoaded || state is ChatAdded || state is ChatDeleted || state is ChatUpdated) {
            final chats = (state as ChatLoaded).chats;
            return chats.isEmpty
                ? _buildEmptyChatsScreen(context)
                : _buildChatListScreen(context, chats);
          } else if (state is ChatError) {
            return _buildErrorScreen(state);
          } else {
            return _buildUnknownStateScreen();
          }
        },
      ),
    );
  }

  Scaffold _buildLoadingScreen() {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Chats'),
      body: Center(child: CircularProgressIndicator()),
    );
  }

  Scaffold _buildEmptyChatsScreen(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Chats'),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Welcome to Memo Chat\n\nWe are happy to have you here\n\nClick the floating action button below to create your first chat\n\nYou can also create an account to sync your chats across devices',
            textAlign: TextAlign.center,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push("/chatName");
        },
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 2.0,
        child: const Icon(Icons.add),
      ),
    );
  }

  Scaffold _buildChatListScreen(BuildContext context, List<String> chats) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Chats'),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(chats[index]),
            leading: Icon(Icons.photo_camera_front_sharp,
                color: Theme.of(context).primaryColor),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<ChatCubit>().deleteChatAt(index);
              },
            ),
            onTap: () {
              context.push("/writeNote", extra: chats[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push("/chatName");
        },
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 2.0,
        child: const Icon(Icons.add),
      ),
    );
  }

  Scaffold _buildErrorScreen(ChatError state) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Chats'),
      body: Center(child: Text('Error: ${state.error}')),
    );
  }

  Scaffold _buildUnknownStateScreen() {
    return const Scaffold(
      appBar: CustomAppBar(title: 'Chats'),
      body: Center(child: Text('Unknown State')),
    );
  }
}
