class Palace {
  const Palace({
    required this.index,
    required this.name,
    required this.positionLabel,
    required this.heavenStem,
    required this.earthStem,
    required this.star,
    required this.door,
    required this.deity,
    required this.hiddenStem,
    required this.notes,
  });

  factory Palace.empty({
    required int index,
    required String name,
    required String positionLabel,
  }) {
    return Palace(
      index: index,
      name: name,
      positionLabel: positionLabel,
      heavenStem: '',
      earthStem: '',
      star: '',
      door: '',
      deity: '',
      hiddenStem: '',
      notes: '',
    );
  }

  factory Palace.fromJson(Map<String, dynamic> json) {
    return Palace(
      index: json['index'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      positionLabel: json['positionLabel'] as String? ?? '',
      heavenStem: json['heavenStem'] as String? ?? '',
      earthStem: json['earthStem'] as String? ?? '',
      star: json['star'] as String? ?? '',
      door: json['door'] as String? ?? '',
      deity: json['deity'] as String? ?? '',
      hiddenStem: json['hiddenStem'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
    );
  }

  final int index;
  final String name;
  final String positionLabel;
  final String heavenStem;
  final String earthStem;
  final String star;
  final String door;
  final String deity;
  final String hiddenStem;
  final String notes;

  Palace copyWith({
    int? index,
    String? name,
    String? positionLabel,
    String? heavenStem,
    String? earthStem,
    String? star,
    String? door,
    String? deity,
    String? hiddenStem,
    String? notes,
  }) {
    return Palace(
      index: index ?? this.index,
      name: name ?? this.name,
      positionLabel: positionLabel ?? this.positionLabel,
      heavenStem: heavenStem ?? this.heavenStem,
      earthStem: earthStem ?? this.earthStem,
      star: star ?? this.star,
      door: door ?? this.door,
      deity: deity ?? this.deity,
      hiddenStem: hiddenStem ?? this.hiddenStem,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'index': index,
      'name': name,
      'positionLabel': positionLabel,
      'heavenStem': heavenStem,
      'earthStem': earthStem,
      'star': star,
      'door': door,
      'deity': deity,
      'hiddenStem': hiddenStem,
      'notes': notes,
    };
  }
}
