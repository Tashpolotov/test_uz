import 'package:flutter/material.dart';

/// Custom text field for entering generation prompt
class PromptInputField extends StatelessWidget {
  final TextEditingController controller;

  const PromptInputField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1.5,
        ),
      ),
      child: TextField(
        controller: controller,
        maxLines: 5,
        style: const TextStyle(fontSize: 16),
        decoration: const InputDecoration(
          hintText: 'Describe what you want to see...',
          hintStyle: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(20),
        ),
        textCapitalization: TextCapitalization.sentences,
      ),
    );
  }
}

