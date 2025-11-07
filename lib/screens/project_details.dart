import 'package:flutter/material.dart';

class ProjectDetails extends StatelessWidget {
  final dynamic project;
  const ProjectDetails({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final title = project['Title'] ?? '';
    final desc = project['Description'] ?? '';
    final thumb = project['Thumbnail'] ?? '';
    final goal = project['GoalAmount'] ?? 0;
    final donated = project['DonatedAmount'] ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF491B6D),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (thumb.isNotEmpty)
                Image.network(thumb, width: double.infinity, height: 200, fit: BoxFit.cover)
              else
                Container(height: 200, color: Colors.grey[200]),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('الهدف: \$${goal}  -  تم التبرع: \$${donated}', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 12),
              Text(desc, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
