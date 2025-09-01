class ZekrModel {
  final int id;
  final String text;
  final int count;

  ZekrModel({
    required this.id,
    required this.text,
    required this.count,
  });

  factory ZekrModel.fromJson(Map<String, dynamic> json) {
    return ZekrModel(
      id: json['id'] ?? 0,
      text: json['text'] ?? '',
      count: json['count'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'count': count,
    };
  }
}
class AzkarResponse {
  final List<ZekrModel> morningAzkar;
  final List<ZekrModel> eveningAzkar;
  final List<ZekrModel> sleepAzkar;
  

  AzkarResponse({
    required this.morningAzkar,
    required this.eveningAzkar,
    required this.sleepAzkar,
     
  });

  factory AzkarResponse.fromJson(Map<String, dynamic> json) {
    return AzkarResponse(
      morningAzkar: (json['morning_azkar'] as List)
          .map((e) => ZekrModel.fromJson(e))
          .toList(),
      eveningAzkar: (json['evening_azkar'] as List)
          .map((e) => ZekrModel.fromJson(e))
          .toList(),
      sleepAzkar: (json['sleep_azkar'] as List)
          .map((e) => ZekrModel.fromJson(e))
          .toList(),
      
    );
  }
}
