import 'package:firebase_auth/firebase_auth.dart';

Future<void> LoginAuth(String email, String pass) async {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: pass,
  );
}
