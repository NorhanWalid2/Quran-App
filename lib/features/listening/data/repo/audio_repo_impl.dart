import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_app/core/utls/api_service.dart';
import '../../data/models/surah_audio_model.dart';
import '../../../../core/errors/failure.dart';
import '../repo/audio_repo.dart';
 

class AudioRepoImpl implements AudioRepo {
  final ApiServices apiService;

  AudioRepoImpl(this.apiService);

  @override
  Future<Either<Failure, SurahAudioModel>> getSurahAudio(int surahNumber) async {
    try {
      final response = await apiService.get(endpoint: 'surah/$surahNumber/ar.alafasy');
      final model = SurahAudioModel.fromJson(response['data']);
      return right(model);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
