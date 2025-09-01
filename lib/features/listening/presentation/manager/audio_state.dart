part of 'audio_cubit.dart';

abstract class SurahAudioState extends Equatable {
  @override
  List<Object> get props => [];
}

class SurahAudioInitial extends SurahAudioState {}

class SurahAudioLoading extends SurahAudioState {}

class SurahAudioSuccess extends SurahAudioState {
  final SurahAudioModel surah;

  SurahAudioSuccess(this.surah);

  @override
  List<Object> get props => [surah];
}

class SurahAudioFailure extends SurahAudioState {
  final String message;

  SurahAudioFailure(this.message);

  @override
  List<Object> get props => [message];
}
