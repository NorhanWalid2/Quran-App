 
import 'package:flutter/material.dart';
 
import 'package:quran_app/features/adkhar/presentation/screens/widgets/adkhar_screen_body.dart';

class AdhkarScreen extends StatelessWidget {
  const AdhkarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AdkharScreenBody(),
    );
  }
}
