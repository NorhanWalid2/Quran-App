import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:quran_app/core/theme_mode.dart';
import 'package:quran_app/core/utls/api_service.dart';

import 'package:quran_app/features/read_quran/data/repo/read_quran_repo_impl.dart';
import 'package:quran_app/features/read_quran/presentation/manager/ayat_cubit/ayat_cubit.dart';
import 'package:quran_app/features/read_quran/presentation/manager/surah_cubit/surah_cubit.dart';
import 'package:quran_app/features/splash/presentation/screens/splash_screen.dart';
import 'package:quran_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create:
                (context) =>
                    SurahCubit(QuranRepoImpl(apiServices: ApiServices(Dio())))
                      ..fetchSurahs(),
          ),
          BlocProvider(
            create:
                (context) =>
                    AllAyatCubit(QuranRepoImpl(apiServices: ApiServices(Dio())))
                      ..fetchAllAyat(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quran App',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode,
      home: SplashScreen(),
    );
  }
}
