import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_project2/routes.dart';
import 'package:my_project2/widgets/customtextfield.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailcontroler = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  bool isloading = false;
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Form(
              key: _formkey,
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
                    "Welcome Back!",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF491B6D),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Email
                  CustomTextField(
                    cont: emailcontroler,
                    hint: 'Enter your Email',
                    validate: (email) {
                      if (email!.contains('@') && email.contains('.'))
                        return null;
                      return "Enter a valid Email";
                    },
                  ),

                  const SizedBox(height: 15),

                  // Password
                  CustomTextField(
                    cont: passwordcontroller,
                    hint: 'Enter Password',
                    isPassword: true,
                    validate: (password) {
                      if (password!.length >= 8) return null;
                      return "Weak Password";
                    },
                  ),

                  const SizedBox(height: 20),

                  // Login Button
                  ElevatedButton(
                    onPressed: () => _login(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF491B6D),
                      minimumSize: const Size(200, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: isloading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Login',
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, Routes.signup);
                    },
                    child: const Text(
                      "Don't have an account? Sign up",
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

  // ================= Firebase Login =================
  _login(BuildContext context) async {
    if (!_formkey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter valid credentials'),
          duration: Duration(milliseconds: 1200),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isloading = true;
    });

    try {
      // تسجيل الدخول عبر Firebase
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailcontroler.text.trim(),
        password: passwordcontroller.text.trim(),
      );

      // إذا تم بنجاح
      Navigator.pushReplacementNamed(context, Routes.home);
    } on FirebaseAuthException catch (e) {
      // التعامل مع الأخطاء
      String message = '';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else {
        message = e.message ?? 'Authentication error';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        isloading = false;
      });
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:my_project2/screens/home.dart';
// import 'package:my_project2/routes.dart';

// import 'package:my_project2/widgets/customtextfield.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   TextEditingController emailcontroler = TextEditingController();
//   TextEditingController passwordcontroller = TextEditingController();

//   bool isloading = false;
//   final _formkey = GlobalKey<FormState>() ;

//   @override
//   Widget build(BuildContext context) {

//      String email = emailcontroler.text;
//      String password = passwordcontroller.text;

//     return Scaffold(

//       appBar: AppBar(title: const Text("Login"), centerTitle: true),

//       body: Padding(
//         padding: const EdgeInsets.all(50),

//         child : Form(
//           key:  _formkey,
//         child: Column(
//           children: 
//           [
//             // Image.asset('assets/images/naqsha.jpg' ,  width: 50, height: 50,),
//             Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSI_KwB7EK5MEJ8ozsH4eJuZ9jQkahpUOp0rQ&s' , width: 150, height: 150,),
            
//             CustomTextField(

//               cont: emailcontroler,
//               hint: 'Enter your Email',
//               validate: (email){
//                if(email!.contains('@') && email.contains('.') ) return null;
//                return "  Enter a valid Email" ;}
              
//             ),
//             CustomTextField(

//               cont: passwordcontroller,
//               hint: 'Enter password',
//               validate: (password){
//                if(password!.length >= 8 ) return null;
//                return "  Weak Passwo "  ;}
//               ,
//             ),
//             TextButton(
//               onPressed: (){
//              Navigator.pushReplacementNamed(context , Routes.signup);
//             },
             

//             child: const Text('didnt have an account?'),
        
//             ),

//             ElevatedButton(
//               onPressed: () => _login(context),
//               child: isloading ? CircularProgressIndicator() :Text('Login'  ), 

//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color.fromARGB(255, 47, 149, 232),
//                 textStyle: TextStyle(fontSize: 16 ,color: const Color.fromARGB(238, 250, 248, 248)
//                 ),
//                 minimumSize: Size(200, 60),
               
//               ),
//             ),
//           ],
//         ),
//       ),
//       )
//     );
//   }

// _login(BuildContext  context)  async{

//   setState(() {
//     isloading =true ;
//   });

// await Future.delayed(Duration (seconds: 1));
// setState(() {
//   isloading = false ;
// });

// if (_formkey.currentState! .validate())
// {
//   Navigator.pushReplacementNamed(context, Routes.home);
// }


// else{
  
//   ScaffoldMessenger.of(context).showSnackBar(
//   SnackBar(
//     content:  Text('Enter Valid Credentials') ,
//     duration: Duration(milliseconds: 1000),
//     backgroundColor: Colors.red,
//   )


//   );


// }
// }

// }
