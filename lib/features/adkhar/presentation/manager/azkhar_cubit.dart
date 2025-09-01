import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:quran_app/features/adkhar/data/models/azkhar_model.dart';

import 'package:quran_app/features/adkhar/data/repo/azkhar_repo.dart';

part 'azkhar_state.dart';

class AzkarCubit extends Cubit<AzkarState> {
  final AzkharRepo repo;
  AzkarCubit(this.repo) : super(AzkarInitial());

  Future<void> fetchAzkar() async {
    emit(AzkarLoading());
    final res = await repo.fetchAzkar();
    res.fold(
      (f) => emit(AzkarFailure(f.errorMessage)),
      (r) => emit(AzkarSuccess(r)),
    );
  }
}
