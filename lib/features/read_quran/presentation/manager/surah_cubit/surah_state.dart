part of 'surah_cubit.dart';

sealed class SurahState extends Equatable {
  const SurahState();

  @override
  List<Object> get props => [];
}

final class SurahInitial extends SurahState {}

final class SurahLoading extends SurahState {}

final class SurahFailure extends SurahState {
  final String errMessage;

  const SurahFailure({required this.errMessage});

  @override
  List<Object> get props => [errMessage];
}

final class SurahSuccess extends SurahState {
  final List<QuranSurah> surahs;

  const SurahSuccess(this.surahs);

  @override
  List<Object> get props => [surahs];
}
