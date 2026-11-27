class Analysis {
  final String label;
  final DateTime date;
  final double? confidence;
  final bool demo;
  const Analysis({required this.label, required this.date, this.confidence, required this.demo});
  Map<String, dynamic> toJson() => {'label': label, 'date': date.toIso8601String(), 'confidence': confidence, 'demo': demo};
  factory Analysis.fromJson(Map<String, dynamic> json) => Analysis(label: json['label'] as String, date: DateTime.parse(json['date'] as String), confidence: (json['confidence'] as num?)?.toDouble(), demo: json['demo'] as bool);
}
