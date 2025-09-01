import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/core/utls/api_service.dart';
import 'package:quran_app/features/listening/data/repo/audio_repo_impl.dart';
import 'package:quran_app/features/listening/presentation/manager/audio_cubit.dart';
import 'package:quran_app/features/listening/presentation/screens/widgets/listening_screen_body.dart';

class ListeningScreen extends StatelessWidget {
  const ListeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => SurahAudioCubit(AudioRepoImpl(ApiServices(Dio()))),
        child: ListeningScreenBody(),
      ),
    );
  }
}
