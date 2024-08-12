import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AllChats extends StatelessWidget {
  const AllChats({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Hero(
            tag: 'chatAvatar_$index',
            child: const CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),
          title: Hero(
            tag: 'chatTitle_$index',
            child: Text('Chat $index'),
          ),
          subtitle: const Text('Last message'),
          onTap: () {
            context.push('/chat', extra: 'Chat $index');
          },
        );
      },
    );
  }
}
