part of 'ayat_cubit.dart';

sealed class AllAyatState extends Equatable {
  const AllAyatState();

  @override
  List<Object> get props => [];
}

final class AllAyatInitial extends AllAyatState {}

final class AllAyatLoading extends AllAyatState {}

final class AllAyatFailure extends AllAyatState {
  final String errMessage;

  const AllAyatFailure({required this.errMessage});

  @override
  List<Object> get props => [errMessage];
}

final class AllAyatSuccess extends AllAyatState {
  final List<Ayah> ayahs;

  const AllAyatSuccess({required this.ayahs});

  @override
  List<Object> get props => [ayahs];
}
