import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:quran_app/features/Authentication/presentation/screens/login.dart';
import 'package:quran_app/features/Authentication/presentation/screens/sign_up.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/custom_buttom.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/login_auth.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/text_field.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();
  String? email, pass;
  GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formkey,
        child: Container(
          height:
              MediaQuery.of(
                context,
              ).size.height, // ✅ كده ياخد ارتفاع الشاشة كاملة
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 255, 223, 198),
                Color.fromARGB(255, 255, 200, 150),
              ],
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).size.height * 0.01,
                10,
                0,
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/hand-drawn-tasbih-illustration.png',
                    height: 300,
                  ),

                  CustomTextField(
                    controller: emailController,
                    hint: 'email',
                    labeltextt: 'email',
                    obscure: false,
                    icon: Icons.email,
                    onchange: (data) {
                      email = data;
                    },
                  ),
                  SizedBox(height: 30),
                  CustomTextField(
                    controller: passwordController,
                    hint: 'password',
                    labeltextt: 'password',
                    obscure: true,
                    icon: Icons.lock_outline,
                    onchange: (data) => pass = data,
                  ),
                  SizedBox(height: 40),
                  CustomButton(
                    conText: 'Log In',
                    ontap: () async {
                      if (formkey.currentState!.validate()) {
                        setState(() {});
                        try {
                          await LoginAuth(email!, pass!);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("✅ LogIn successfully"),
                            ),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return HomeScreen();
                              },
                            ),
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'user-not-found') {
                            print('No user found for that email.');
                          } else if (e.code == 'wrong-password') {
                            print('Wrong password provided for that user.');
                          }
                        }
                      }
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t have account ?'),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return SignUp();
                              },
                            ),
                          );
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 0, 0, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
