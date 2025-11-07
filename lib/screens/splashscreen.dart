import 'package:flutter/material.dart';
import 'dart:async';
import 'login.dart'; // صفحة تسجيل الدخول

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // الانتقال تلقائيًا بعد 3 ثواني
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Login()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
   body: Center(
     child: SizedBox(
          width: 300,  // عرض اللوجو
          height: 300, // ارتفاع اللوجو
          child: Image.asset(
            'assets/images/imran.png',
            fit: BoxFit.contain, // تحافظ على نسبة الصورة
          ),
        ),
      ),
    );
  }
}
