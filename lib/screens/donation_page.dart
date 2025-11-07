
import 'package:flutter/material.dart';

class DonationPage extends StatefulWidget {
  final String projectTitle;
  const DonationPage({super.key, required this.projectTitle});

  @override
  State<DonationPage> createState() => _DonationPageState();
}

class _DonationPageState extends State<DonationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  bool isLoading = false;

  void _submitDonation() async {
    if (_formKey.currentState!.validate()) {
      setState(() { isLoading = true; });

      await Future.delayed(const Duration(seconds: 1)); // محاكاة إرسال البيانات

      setState(() { isLoading = false; });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إرسال تبرعك بنجاح 💖')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تبرع لمشروع ${widget.projectTitle}')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'الاسم'),
                validator: (value) => value!.isEmpty ? 'ادخل اسمك' : null,
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'البريد الإلكتروني'),
                validator: (value) => value!.contains('@') ? null : 'ادخل بريد صحيح',
              ),
              TextFormField(
                controller: amountController,
                decoration: const InputDecoration(labelText: 'المبلغ (USD)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'ادخل المبلغ' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitDonation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF491B6D),
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('تبرع الآن', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
