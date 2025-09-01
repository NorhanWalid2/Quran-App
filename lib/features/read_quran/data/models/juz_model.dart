import 'package:quran_app/features/read_quran/data/models/ayat_model.dart';

class JuzResponse {
  final int juzNumber;
  final List<Ayah> ayahs;

  JuzResponse({ required this.juzNumber, required this.ayahs });

  factory JuzResponse.fromJson(Map<String, dynamic> json) {
    return JuzResponse(
      juzNumber: json['juz'],
      ayahs: List<Ayah>.from(json['ayahs'].map((x) => Ayah.fromJson(x))),
    );
  }
}
