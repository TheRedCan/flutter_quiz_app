import 'package:flutter/material.dart';

class AnswerOptionButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const AnswerOptionButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(color: Colors.deepPurple.shade200),
          alignment: Alignment.centerRight,
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.right,
        ),
      ),
    );
  }
}
