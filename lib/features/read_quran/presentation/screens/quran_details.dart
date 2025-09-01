import 'package:flutter/material.dart';
import 'package:quran_app/features/read_quran/presentation/screens/widgets/quran_details_body.dart';

class QuranDetails extends StatelessWidget {
  QuranDetails({super.key, required this.surahNumber, required this.surahName,   required this.numberAyat});
  final int surahNumber;
  final String surahName;
final int numberAyat;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 246, 238, 230),
              Color.fromARGB(255, 233, 206, 180),
            ],
          ),
        ),
        child: SafeArea(
          child: QuranDetailsBody(
            surahNumber: surahNumber,
            surahName: surahName,
            numberAyat:numberAyat,
          ),
        ),
      ),
    );
  }
}
