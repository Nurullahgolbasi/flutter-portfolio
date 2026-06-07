import 'package:flutter/material.dart';

class ProgramSection extends StatelessWidget {
  final String title;
  final List<String> items;

  const ProgramSection({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF0D47A1),
              decoration: TextDecoration.underline,
            )),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Text('• $item', style: const TextStyle(fontSize: 14, color: Colors.black87)),
            )),
      ],
    );
  }
}
