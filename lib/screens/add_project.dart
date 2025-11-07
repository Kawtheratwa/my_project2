
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class AddProjectPage extends StatefulWidget {
  const AddProjectPage({super.key});

  @override
  State<AddProjectPage> createState() => _AddProjectPageState();
}

class _AddProjectPageState extends State<AddProjectPage> {
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final regionController = TextEditingController();
  final goalController = TextEditingController();

  File? _imageFile;
  bool uploading = false;

  // 🔹 دالة لاختيار الصورة
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  // 🔹 دالة لرفع الصورة إلى Firebase Storage
  Future<String> uploadImage(File imageFile) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child('projects_images')
        .child('${DateTime.now().millisecondsSinceEpoch}.jpg');

    await ref.putFile(imageFile);
    return await ref.getDownloadURL(); // الرابط النهائي
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة مشروع جديد")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'اسم المشروع')),
              TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: 'الوصف')),
              TextFormField(
                  controller: regionController,
                  decoration: const InputDecoration(labelText: 'المنطقة')),
              TextFormField(
                  controller: goalController,
                  decoration: const InputDecoration(labelText: 'المبلغ المطلوب')),
              const SizedBox(height: 20),

              // 🔹 زر اختيار الصورة
              _imageFile != null
                  ? Image.file(_imageFile!, height: 150)
                  : TextButton.icon(
                      onPressed: pickImage,
                      icon: const Icon(Icons.image),
                      label: const Text("اختيار صورة من المعرض"),
                    ),

              const SizedBox(height: 20),

              // 🔹 زر الإضافة
              ElevatedButton(
                onPressed: uploading
                    ? null
                    : () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() => uploading = true);

                          String imageUrl = '';
                          if (_imageFile != null) {
                            imageUrl = await uploadImage(_imageFile!);
                          }

                          await FirebaseFirestore.instance
                              .collection('projects')
                              .add({
                            'title': titleController.text,
                            'description': descController.text,
                            'region': regionController.text,
                            'goalAmount':
                                int.tryParse(goalController.text) ?? 0,
                            'donatedAmount': 0,
                            'imageUrl': imageUrl,
                          });

                          setState(() => uploading = false);
                          Navigator.pop(context);
                        }
                      },
                child: uploading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('إضافة المشروع'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
