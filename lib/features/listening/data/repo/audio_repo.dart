import 'package:dartz/dartz.dart';
import '../../data/models/surah_audio_model.dart';
import '../../../../core/errors/failure.dart';

abstract class AudioRepo {
  Future<Either<Failure, SurahAudioModel>> getSurahAudio(int surahNumber);
}
