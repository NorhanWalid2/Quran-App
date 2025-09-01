class Ayah {
  final int number;
  final String text;
  final int surahNumber;
  final String surahName;
  final int juz;

  Ayah({
    required this.number,
    required this.text,
    required this.surahNumber,
    required this.surahName,
    required this.juz,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      number: json['number'],
      text: json['text'],
      surahNumber: json['surah']['number'],
      surahName: json['surah']['englishName'], // لو عايزة العربي بدليها بـ ['name']
      juz: json['juz'],
    );
  }
}
