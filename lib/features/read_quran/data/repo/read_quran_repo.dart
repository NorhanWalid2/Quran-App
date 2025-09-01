import 'package:dartz/dartz.dart';
import 'package:quran_app/core/errors/failure.dart';
import 'package:quran_app/features/read_quran/data/models/ayat_model.dart';
import 'package:quran_app/features/read_quran/data/models/juz_model.dart';
import 'package:quran_app/features/read_quran/data/models/surah_model.dart';
 

abstract class QuranRepo {
  Future<Either<Failure, List<QuranSurah>>>fetchSurah();
   
   Future<Either<Failure, List<Ayah>>> fetchAllAyat();
   //Future<Either<Failure, List<AudioModel>>> fetchAudio(int surahNumber);
}
