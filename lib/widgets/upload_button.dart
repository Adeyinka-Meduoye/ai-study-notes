import 'package:flutter/material.dart';

class UploadButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isDisabled;

  const UploadButton({super.key, required this.onPressed, this.isDisabled = false});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isDisabled ? null : onPressed,
      child: const Text('Upload Notes (PDF/Image/Text)'),
    );
  }
}