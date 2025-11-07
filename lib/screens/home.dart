import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'donation_page.dart'; // صفحة التبرع
import 'project_details.dart'; // صفحة تفاصيل المشروع (اختياري)

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  List projects = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchProjects();
  }

  // جلب المشاريع من Firestore
  Future<void> fetchProjects() async {
    try {
      final snapshot = await FirebaseFirestore.instance.collection('projects').get();
      final data = snapshot.docs.map((doc) => doc.data()).toList();

      setState(() {
        projects = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (error != null) return Scaffold(body: Center(child: Text('Error: $error')));

    return Scaffold(
      appBar: AppBar(
        title: const Text('مشاريع عمران لإعادة إعمار غزة'),
        backgroundColor: const Color(0xFF491B6D),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: projects.length,
          itemBuilder: (context, index) {
            final p = projects[index];
            final title = p['Title'] ?? 'مشروع';
            final desc = p['Description'] ?? '';
            final thumb = p['Thumbnail'] ?? '';
            final goal = p['GoalAmount'] ?? 0;
            final donated = p['DonatedAmount'] ?? 0;

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (thumb.isNotEmpty)
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                      child: Image.network(thumb,
                          width: double.infinity, height: 180, fit: BoxFit.cover),
                    )
                  else
                    Container(height: 180, color: Colors.grey[200]),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(title,
                        style:
                            const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('الهدف: \$${goal} - تم التبرع: \$${donated}'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      DonationPage(projectTitle: title)),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF491B6D),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('تبرع',
                              style: TextStyle(color: Colors.white)),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ProjectDetails(project: p)),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[300],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text('تفاصيل',
                              style: TextStyle(color: Colors.black)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

