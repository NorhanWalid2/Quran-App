// azkar_state.dart
 
part of 'azkhar_cubit.dart';
sealed class AzkarState extends Equatable {
  const AzkarState();
  @override List<Object> get props => [];
}
class AzkarInitial extends AzkarState {}
class AzkarLoading extends AzkarState {}
class AzkarFailure extends AzkarState {
  final String err; const AzkarFailure(this.err);
  @override List<Object> get props => [err];
}
class AzkarSuccess extends AzkarState {
  final AzkarResponse azkar;
  const AzkarSuccess(this.azkar);
  @override List<Object> get props => [azkar];
}
