import 'package:flutter/material.dart';

Future<String?> showEditChatDialog({
  required BuildContext context,
  required String oldChatName,
}) async {
  final TextEditingController controller =
      TextEditingController(text: oldChatName);

  return await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Edit Chat Name'),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(
          labelText: 'New Chat Name',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(controller.text);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}
