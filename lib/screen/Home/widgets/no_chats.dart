import 'package:flutter/material.dart';

class NoChatsAvailable extends StatelessWidget {
  const NoChatsAvailable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'No Chats Available',
        style: TextStyle(
          fontSize: 18,
          color: Colors.grey,
        ),
      ),
    );
  }
}
