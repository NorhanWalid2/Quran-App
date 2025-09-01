import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quran_app/features/listening/data/models/surah_audio_model.dart';
import 'package:quran_app/features/listening/data/repo/audio_repo.dart';
 

part 'audio_state.dart';

class SurahAudioCubit extends Cubit<SurahAudioState> {
  final AudioRepo audioRepo;

  SurahAudioCubit(this.audioRepo) : super(SurahAudioInitial());

  Future<void> fetchSurahAudio(int surahNumber) async {
    emit(SurahAudioLoading());

    final result = await audioRepo.getSurahAudio(surahNumber);

    result.fold(
      (failure) => emit(SurahAudioFailure(failure.errorMessage)),
      (data) => emit(SurahAudioSuccess(data)),
    );
  }
}
