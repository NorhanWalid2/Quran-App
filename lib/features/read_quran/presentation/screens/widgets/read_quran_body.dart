import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/utls/api_service.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';
import 'package:quran_app/features/read_quran/data/repo/read_quran_repo_impl.dart';
import 'package:quran_app/features/read_quran/presentation/manager/ayat_cubit/ayat_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/manager/juz_cubit/juz_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/manager/surah_cubit/surah_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/screens/widgets/quick_access.dart';
import 'package:quran_app/features/read_quran/presentation/screens/widgets/tab_bar.dart';

class ReadingQuranScreenBody extends StatefulWidget {
  const ReadingQuranScreenBody({super.key});

  @override
  State<ReadingQuranScreenBody> createState() => _ReadingQuranScreenBodyState();
}

class _ReadingQuranScreenBodyState extends State<ReadingQuranScreenBody> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // optional: adds safe area & handles height
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 246, 238, 230),
              Color.fromARGB(255, 233, 206, 180),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 8,
              left: 16,
              right: 16,
              bottom: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row with Back and Settings
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return HomeScreen();
                            },
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        size: 30,
                        color: const Color.fromARGB(255, 7, 78, 113),
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Read Quran',
                      style: TextStyle(
                        fontSize: 30,
                        color: const Color.fromARGB(255, 7, 78, 113),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Column(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.settings,
                            size: 30,
                            color: const Color.fromARGB(255, 7, 78, 113),
                          ),
                        ),
                        Text(
                          'Settings',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 7, 78, 113),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Quick Access', style: TextStyle(fontSize: 20)),
                const SizedBox(height: 10),
                QuickAccess(),
                SizedBox(height: 20),

                SizedBox(
                  height: MediaQuery.of(context).size.height - 200,
                  child: TabBarr(),
                ),

                // ✅ Just add TabBarr directly
              ],
            ),
          ),
        ),
      ),
    );
  }
}
