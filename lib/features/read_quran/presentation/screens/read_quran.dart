import 'package:flutter/material.dart';
import 'package:quran_app/features/read_quran/presentation/screens/widgets/read_quran_body.dart';
 

class ReadingQuranScreen extends StatelessWidget {
  const ReadingQuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ReadingQuranScreenBody());
  }
}
