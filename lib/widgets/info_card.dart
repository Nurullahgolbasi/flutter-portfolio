import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String icon;
  final String text;
  final bool italic;

  const InfoCard({super.key, required this.icon, required this.text, this.italic = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFB3E5FC)),
      ),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: TextStyle(
                    fontStyle: italic ? FontStyle.italic : FontStyle.normal, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
