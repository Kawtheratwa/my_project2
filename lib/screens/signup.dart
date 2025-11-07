import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_project2/routes.dart';
import 'package:my_project2/widgets/customtextfield.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignupState();
}

class _SignupState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                   Image.asset('assets/images/imran.png',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Create Your Account",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF491B6D),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Full Name
                  CustomTextField(
                    cont: nameController,
                    hint: 'Full Name',
                    validate: (name) {
                      if (name!.isNotEmpty) return null;
                      return "Enter your name";
                    },
                  ),

                  // Email
                  CustomTextField(
                    cont: emailController,
                    hint: 'Email Address',
                    validate: (email) {
                      if (email!.contains('@') && email.contains('.'))
                        return null;
                      return "Enter a valid email";
                    },
                  ),

                  // Password
                  CustomTextField(
                    cont: passwordController,
                    hint: 'Password',
                    isPassword: true,
                    validate: (password) {
                      if (password!.length >= 8) return null;
                      return "Password must be at least 8 characters";
                    },
                  ),

                  const SizedBox(height: 20),

                  // Sign Up Button
                  ElevatedButton(
                    onPressed: () => _signup(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF491B6D),
                      minimumSize: const Size(200, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Sign Up',
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, Routes.login);
                    },
                    child: const Text(
                      "Already have an account? Login",
                      style: TextStyle(color: Color(0xFF491B6D)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _signup(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      try {
        // إنشاء حساب جديد في Firebase
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        // التسجيل ناجح → الانتقال للشاشة الرئيسية
        Navigator.pushReplacementNamed(context, Routes.home);
      } on FirebaseAuthException catch (e) {
        String message = '';
        if (e.code == 'weak-password') {
          message = 'The password provided is too weak.';
        } else if (e.code == 'email-already-in-use') {
          message = 'The account already exists for that email.';
        } else {
          message = e.message!;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.red,
          ),
        );
      } finally {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
}





// import 'package:flutter/material.dart';
// import 'package:my_project2/widgets/customtextfield.dart';
// import 'package:my_project2/routes.dart';

// class SignUp extends StatefulWidget {
//   SignUp({super.key});

//   @override
//   State<SignUp> createState() => _SignUpState();
// }

// class _SignUpState extends State<SignUp> {
//   TextEditingController namecontroler = TextEditingController();
//   TextEditingController emailcontroler = TextEditingController();
//   TextEditingController passwordcontroller = TextEditingController();
//   TextEditingController confirmpasscontroler = TextEditingController();

//   bool isLoading = false;
//   final _formkey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(10.0),

//           child: Form(
//             key: _formkey,
//             child: Column(
//               children: [
//                 SizedBox(height: 70),
//                 Image.asset( 'Thikraiat.jpj',
//                   height: 100,
//                 ),
//                 SizedBox(height: 35),

//                 Text(
//                   'Create An Account ',
//                   style: TextStyle(
//                     color: Color(0xFF491B6D),
//                     fontWeight: FontWeight.normal,
//                     fontSize: 20,
//                   ),
//                 ),
//                 CustomTextField(
//                   cont: namecontroler,
//                   hint: 'Name',
//                   validate: (name) {
//                     if (name == null || name.isEmpty) {
//                       return "Please enter your name";
//                     }
//                     return null;
//                   },
//                 ),

//                 CustomTextField(
//                   cont: emailcontroler,
//                   hint: 'Email Address',
//                   validate: (email) {
//                     if (email!.contains('@') && email.contains('.'))
//                       return null;
//                     return "  Enter a valid Email";
//                   },
//                 ),

//                 CustomTextField(
//                   cont: passwordcontroller,
//                   hint: 'Password',
//                   // obscureText = true,
//                   validate: (password) {
//                     if (password!.length >= 8) return null;
//                     return "  Weak Passwo ";
//                   },
//                 ),

//                 CustomTextField(
//                   cont: confirmpasscontroler,
//                   hint: ' Confirm Password',
//                   validate: (confirm) {
//                     if (confirm == passwordcontroller.text) return null;
//                     return "return confirm password";
//                   },
//                 ),
          

//                 ElevatedButton(
//                   onPressed: () => _signup(context),
//                   child: Text('SignUp'),

//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color.fromARGB(255, 47, 149, 232),
//                     textStyle: TextStyle(
//                       fontSize: 16,
//                       color: const Color.fromARGB(238, 250, 248, 248),
//                     ),
//                     minimumSize: Size(200, 60),
//                   ),
//                 ),
//                       TextButton(
//                   onPressed: () {
//                     Navigator.pushReplacementNamed(context, Routes.login);
//                   },

//                   child: const Text('I Have an account already  '),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   _signup(BuildContext context) async {
//     await Future.delayed(Duration(seconds: 1));

//     if (_formkey.currentState!.validate()) {
//       Navigator.pushReplacementNamed(context, Routes.home);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Enter Valid Credentials'),
//           duration: Duration(milliseconds: 1000),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
// }
