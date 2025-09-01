import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:quran_app/features/Welcom_pages/presentation/screens/welcom_page.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';

class SplashScreenBody extends StatelessWidget {
  const SplashScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Center(
        child: LottieBuilder.asset(
          "assets/lottie/Animation - 1749662709197.json",
        ),
      ),
      nextScreen: HomeScreen(),
      splashIconSize: 300,
      backgroundColor: Color.fromARGB(255, 255, 223, 198),
    );
  }
}
