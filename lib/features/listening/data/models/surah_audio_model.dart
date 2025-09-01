import 'package:quran_app/features/listening/data/models/ayah_audio_model.dart';

class SurahAudioModel {
  final int number;
  final String name;
  final String englishName;
  final int numberOfAyahs;
  final List<AyahAudioModel> ayahs;

  SurahAudioModel({
    required this.number,
    required this.name,
    required this.englishName,
    required this.numberOfAyahs,
    required this.ayahs,
  });

  factory SurahAudioModel.fromJson(Map<String, dynamic> json) {
    return SurahAudioModel(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      numberOfAyahs: json['numberOfAyahs'],
      ayahs: (json['ayahs'] as List)
          .map((e) => AyahAudioModel.fromJson(e))
          .toList(),
    );
  }
}
