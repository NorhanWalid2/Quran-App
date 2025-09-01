import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/utls/azkhar_api_service.dart';
import 'package:quran_app/features/adkhar/data/repo/azkhar_repo_impl.dart';
import 'package:quran_app/features/adkhar/presentation/manager/azkhar_cubit.dart';
import 'package:quran_app/features/adkhar/presentation/screens/widgets/tapbar.dart';
import 'package:quran_app/features/home/presentation/screens/home_screen.dart';

class AdkharScreenBody extends StatelessWidget {
  const AdkharScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 246, 238, 230),
            Color.fromARGB(255, 233, 206, 180),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 8),
        child: Column(
          children: [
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
                    color: Color.fromARGB(255, 7, 78, 113),
                  ),
                ),
                Spacer(),
                Text(
                  'Adkhar',
                  style: TextStyle(
                    fontSize: 30,
                    color: Color.fromARGB(255, 7, 78, 113),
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
                        color: Color.fromARGB(255, 7, 78, 113),
                      ),
                    ),
                    Text(
                      'Settings',
                      style: TextStyle(
                        color: Color.fromARGB(255, 7, 78, 113),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: BlocProvider(
                create:
                    (context) =>
                        AzkarCubit(AzkarRepoImpl(AzkharApiService(Dio())))
                          ..fetchAzkar(),
                child: TabBarr(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
