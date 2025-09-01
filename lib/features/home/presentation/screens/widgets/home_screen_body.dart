import 'package:flutter/material.dart';
import 'package:quran_app/features/Authentication/presentation/screens/widgets/text_field.dart';
import 'package:quran_app/features/adkhar/presentation/screens/adhkar_screen.dart';
import 'package:quran_app/features/home/presentation/screens/widgets/custom_app_bar.dart';
import 'package:quran_app/features/home/presentation/screens/widgets/last_read_details.dart';
import 'package:quran_app/features/listening/presentation/screens/listening_screen.dart';
import 'package:quran_app/features/read_quran/presentation/screens/read_quran.dart';

class HomeScreenBody extends StatefulWidget {
  const HomeScreenBody({super.key});

  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> {
  final SearchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 246, 238, 230),
              Color.fromARGB(255, 233, 206, 180),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 16.0,
            right: 16,
            top: 16,
            bottom: 16,
          ),
          child: Column(
            children: [
              //SizedBox(height: 40),
              CustomAppBar(),
              SizedBox(height: 20),
              LAsrReadDetails(),
              SizedBox(height: 16),
              CustomTextField(
                hint: 'Search',
                labeltextt: 'Search',
                obscure: false,
                controller: SearchController,
                icon: Icons.search,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ReadingQuranScreen();
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: 150,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 236, 234),
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/Download premium image of Festive Ramadan phone wallpaper design by Adjima about islamic background, ramadan, eid mubarak, ramadan backgrounds, and beige cream background aesthetic 6010271.jpg',
                            ), // حط هنا الخلفية الإسلامية
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Quran ',
                                style: TextStyle(
                                  fontSize: 25,
                                  color: const Color.fromARGB(218, 1, 11, 63),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Icon(
                                Icons.menu_book_outlined,
                                size: 70,
                                color: Color(0xFF7E57C2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ListeningScreen();
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: 120,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color.fromARGB(255, 234, 236, 234),
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/Download premium image of Festive Ramadan phone wallpaper design by Adjima about islamic background, ramadan, eid mubarak, ramadan backgrounds, and beige cream background aesthetic 6010271.jpg',
                            ), // حط هنا الخلفية الإسلامية
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Listening ',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: const Color.fromARGB(218, 1, 11, 63),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Icon(
                                Icons.headphones,
                                size: 50,
                                color: Color(0xFF26A69A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return AdhkarScreen();
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: 120,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 236, 234),
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/Download premium image of Festive Ramadan phone wallpaper design by Adjima about islamic background, ramadan, eid mubarak, ramadan backgrounds, and beige cream background aesthetic 6010271.jpg',
                            ), // حط هنا الخلفية الإسلامية
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Test ',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: const Color.fromARGB(218, 1, 11, 63),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Icon(
                                Icons.assignment_turned_in,
                                size: 50,
                                color: Color(0xFFFFB74D),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return AdhkarScreen();
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: 150,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 234, 236, 234),
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/Download premium image of Festive Ramadan phone wallpaper design by Adjima about islamic background, ramadan, eid mubarak, ramadan backgrounds, and beige cream background aesthetic 6010271.jpg',
                            ), // حط هنا الخلفية الإسلامية
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                'Adhkar ',
                                style: TextStyle(
                                  fontSize: 25,
                                  color: const Color.fromARGB(218, 1, 11, 63),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Icon(
                                Icons.mosque_rounded,
                                size: 70,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
