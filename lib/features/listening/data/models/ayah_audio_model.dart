class AyahAudioModel {
  final int number;
  final String text;
  final String audio;

  AyahAudioModel({
    required this.number,
    required this.text,
    required this.audio,
  });

  factory AyahAudioModel.fromJson(Map<String, dynamic> json) {
    return AyahAudioModel(
      number: json['number'],
      text: json['text'],
      audio: json['audio'],
    );
  }
}
