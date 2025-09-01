import 'package:flutter/material.dart';
import 'package:quran_app/features/Authentication/presentation/screens/login.dart';
import 'package:quran_app/features/Authentication/presentation/screens/sign_up.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// استبدليه بالمسار الحقيقي

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  bool onLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 255, 223, 198),
              Color.fromARGB(255, 255, 200, 150),
            ],
          ),
        ),
        child: Stack(
          children: [
            PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  onLastPage = (index == 2);
                });
              },
              children: [
                buildPage(
                  image: 'assets/images/Animation - 1749667431133.gif',
                  title: 'اقرأ القرآن بسهولة',
                  subtitle:
                      'نوفر لك نسخة رقمية من القرآن الكريم بتصميم بسيط وجذاب',
                ),
                buildPage(
                  image: 'assets/images/Animation - 1749669027347.gif',
                  title: 'استمع لتلاوات بأجمل الأصوات',
                  subtitle: 'استمع لآيات الله بصوت كبار القراء بجودة عالية',
                ),
                buildPage(
                  image: 'assets/images/Animation - 1749669412513.gif',
                  title: 'تابع وردك اليومي',
                  subtitle:
                      'حدد أهدافك في القراءة والتزم بورد يومي يساعدك على المواظبة',
                ),
              ],
            ),
            // المؤشر
            Container(
              alignment: const Alignment(0, 0.65),
              child: SmoothPageIndicator(
                controller: _controller,
                count: 3,
                effect: WormEffect(
                  dotColor: Colors.black,
                  activeDotColor: Colors.white,
                ),
              ),
            ),
            // الزر
            if (onLastPage)
              Positioned(
                bottom: 40,
                left: 80,
                right: 80,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Login()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'ابدأ الآن',
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget buildPage({
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
      child: Column(
        children: [
          Image.asset(image, height: 250),
          const SizedBox(height: 40),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              color: Color.fromARGB(255, 37, 35, 35),
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(104, 0, 0, 0),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
