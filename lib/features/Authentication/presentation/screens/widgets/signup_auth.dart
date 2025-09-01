import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

Future<void> SignUpAuth(
  String username,
  String email,
  String pass,
  BuildContext context,
) async {
  
    // ✅ إنشاء حساب
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: pass);

    
}

Future AddUser(String username, String email, String pass) async {
  CollectionReference users = FirebaseFirestore.instance.collection('users');
  return users
      .add({'username': username, 'email': email, 'password': pass})
      .then((value) => print("User Added"))
      .catchError((error) => print("Failed to add user: $error"));
}
