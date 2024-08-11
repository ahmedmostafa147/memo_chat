import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatNameScreen extends StatelessWidget {
  const ChatNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat'),
      ),
      body: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
          ),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Name OF Note',
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.clear_all),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/chat');
        },
        child: const Icon(Icons.check),
      ),
    );
  }
}
