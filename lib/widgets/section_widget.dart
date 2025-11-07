

import 'package:flutter/material.dart';

class SectionWidget extends StatelessWidget {
  final String sectionTitle;
  const SectionWidget({super.key, required this.sectionTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          sectionTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Text(
          ' Show All ',
          style: TextStyle(color: Colors.blue),
        )
      ],
    );
  }
}
