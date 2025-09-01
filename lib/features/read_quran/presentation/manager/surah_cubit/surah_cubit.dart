import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quran_app/features/read_quran/data/repo/read_quran_repo.dart';
import 'package:quran_app/features/read_quran/data/models/surah_model.dart';

part 'surah_state.dart';

class SurahCubit extends Cubit<SurahState> {
  final QuranRepo surahRepo;

  SurahCubit(this.surahRepo) : super(SurahInitial());

  Future<void> fetchSurahs() async {
    emit(SurahLoading());
    var result = await surahRepo.fetchSurah();
    result.fold(
      (failure) => emit(SurahFailure(errMessage: failure.errorMessage)),
      (surahs) => emit(SurahSuccess(surahs)),
    );
  }
}
