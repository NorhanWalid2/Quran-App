import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quran_app/features/read_quran/data/models/ayat_model.dart';
 
import 'package:quran_app/features/read_quran/data/repo/read_quran_repo.dart';
import 'package:quran_app/core/errors/failure.dart';

part 'ayat_state.dart';

class AllAyatCubit extends Cubit<AllAyatState> {
  final QuranRepo quranRepo;

  AllAyatCubit(this.quranRepo) : super(AllAyatInitial());

  Future<void> fetchAllAyat() async {
    emit(AllAyatLoading());
    Either<Failure, List<Ayah>> result = await quranRepo.fetchAllAyat();

    result.fold(
      (failure) => emit(AllAyatFailure(errMessage: failure.errorMessage)),
      (ayahs) => emit(AllAyatSuccess(ayahs: ayahs)),
    );
  }
}
