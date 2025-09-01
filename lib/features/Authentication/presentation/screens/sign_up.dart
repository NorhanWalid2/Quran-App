import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/custom_buttom.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/signup_auth.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/text_field.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final emailController = TextEditingController();
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  String? email, pass, userName;

  Future<void> handleAddUsers() async {
    CollectionReference users = FirebaseFirestore.instance.collection('users');
    return users
        .add({
          'username': userName, // John Doe
          'email': email, // Stokes and Sons
          'password': pass, // 42
        })
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  GlobalKey<FormState> formkey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formkey,
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          decoration: const BoxDecoration(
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
                    height: 280,
                  ),
                  CustomTextField(
                    controller: userNameController,
                    hint: 'username',
                    labeltextt: 'username',
                    obscure: false,
                    icon: Icons.person_outline,
                    onchange: (data) {
                      userName = data;
                    },
                  ),
                  const SizedBox(height: 30),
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
                  const SizedBox(height: 30),
                  CustomTextField(
                    controller: passwordController,
                    hint: 'password',
                    labeltextt: 'password',
                    obscure: true,
                    icon: Icons.lock_outline,
                    onchange: (data) {
                      pass = data;
                    },
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    conText: 'SIGN UP',
                    ontap: () async {
                      if (formkey.currentState!.validate()) {
                        setState(() {});
                        try {
                          // ✅ إنشاء حساب
                          await SignUpAuth(userName!, email!, pass!, context);
                          await handleAddUsers();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("✅ Account created successfully"),
                            ),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HomeScreen(),
                            ),
                          );
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("❌ Weak password")),
                            );
                          } else if (e.code == 'email-already-in-use') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("❌ Email already in use"),
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("❌ Error: $e")),
                          );
                        }
                      }
                    },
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
