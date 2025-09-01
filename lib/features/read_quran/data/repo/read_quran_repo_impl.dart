import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_app/core/errors/failure.dart';

import 'package:quran_app/core/utls/api_service.dart';
import 'package:quran_app/features/read_quran/data/models/ayat_model.dart';
import 'package:quran_app/features/read_quran/data/models/juz_model.dart';
import 'package:quran_app/features/read_quran/data/models/surah_model.dart';
import 'package:quran_app/features/read_quran/data/repo/read_quran_repo.dart';

class QuranRepoImpl implements QuranRepo {
  final ApiServices apiServices;

  QuranRepoImpl({required this.apiServices});

  @override
  Future<Either<Failure, List<QuranSurah>>> fetchSurah() async {
    try {
      var data = await apiServices.get(endpoint: 'surah');
      List<QuranSurah> surahs = [];
      for (var item in data['data']) {
        surahs.add(QuranSurah.fromJson(item));
      }
      return right(surahs);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      } else {
        return left(ServerFailure(e.toString()));
      }
    }
  }

 

  Future<Either<Failure, List<Ayah>>> fetchAllAyat() async {
  try {
    var data = await apiServices.get(endpoint: 'quran/quran-uthmani');
    List<Ayah> ayat = [];

    for (var surah in data['data']['surahs']) {
      final surahNumber = surah['number'];
      final surahName = surah['englishName']; // أو ['name'] لو عايز بالعربي

      for (var ayah in surah['ayahs']) {
        ayat.add(Ayah.fromJson({
          ...ayah,
          'surah': {
            'number': surahNumber,
            'englishName': surahName,
          }
        }));
      }
    }

    return right(ayat);
  } catch (e) {
    if (e is DioException) {
      return left(ServerFailure.fromDioException(e));
    } else {
      return left(ServerFailure(e.toString()));
    }
  }
}

}
