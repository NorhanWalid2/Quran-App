import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:quran_app/core/errors/failure.dart';
import 'package:quran_app/core/utls/azkhar_api_service.dart';
 
import 'package:quran_app/features/adkhar/data/models/azkhar_model.dart';
import 'package:quran_app/features/adkhar/data/repo/azkhar_repo.dart';
 
class AzkarRepoImpl implements AzkharRepo {
  final AzkharApiService api;

  AzkarRepoImpl(this.api);

  @override
  Future<Either<Failure, AzkarResponse>> fetchAzkar() async {
    try {
      final data = await api.get();
      final model = AzkarResponse.fromJson(data );
      return right(model);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
