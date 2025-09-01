import 'package:dartz/dartz.dart';
import 'package:quran_app/features/adkhar/data/models/azkhar_model.dart';
 
import '../../../../core/errors/failure.dart';

abstract class AzkharRepo {
  Future<Either<Failure, AzkarResponse>> fetchAzkar();
}
