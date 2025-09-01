// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:quran_app/features/read_quran/data/models/juz_model.dart';
// import 'package:quran_app/features/read_quran/data/repo/surah_repo.dart';

// part 'juz_state.dart';

// class JuzCubit extends Cubit<JuzState> {
//   final QuranRepo quranRepo;
//   JuzCubit(this.quranRepo) : super(JuzInitial());
//   Future<void> fetchJuz() async {
//     emit(JuzLoading());

//     var result = await quranRepo.fetchAllJuz();
//     result.fold((failure) {
//       print('❌ Error: ${failure.errorMessage}'); // اطبعي الخطأ الحقيقي
//       emit(JuzFailure(errMessage: 'Error: ${failure.errorMessage}'));
//     }, (juzList) => emit(JuzSuccess(juzs: juzList)));
//   }
// }
