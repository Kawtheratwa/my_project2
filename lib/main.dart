import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // ✅ Firebase Core
import 'package:my_project2/screens/add_project.dart';
import 'package:my_project2/screens/splashscreen.dart';
import 'firebase_options.dart'; // ✅ ملف التهيئة
import 'package:my_project2/screens/home.dart';
import 'package:my_project2/routes.dart';
import 'package:my_project2/screens/signup.dart';
import 'screens/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ تهيئة Firebase قبل تشغيل التطبيق
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Academy App',
      routes: {
        Routes.login: (context) => const Login(),
        Routes.home: (context) => const ProjectsPage(),
        Routes.signup: (context) => const SignUp(),
      },
      home: const AddProjectPage(), // 🔹 نبدأ من شاشة تسجيل الدخول
    );
  }
}
