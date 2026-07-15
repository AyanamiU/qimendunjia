class QimenBasicInfo {
  const QimenBasicInfo({
    required this.name,
    required this.gender,
    required this.purpose,
    required this.question,
    required this.location,
    required this.dateTime,
    required this.calendarText,
    required this.ganZhiText,
    required this.jieQiText,
    required this.startMethod,
    required this.dunType,
    required this.juNumber,
    required this.notes,
  });

  factory QimenBasicInfo.empty() {
    return QimenBasicInfo(
      name: '',
      gender: '男',
      purpose: '',
      question: '',
      location: '',
      dateTime: DateTime.now(),
      calendarText: '',
      ganZhiText: '',
      jieQiText: '',
      startMethod: '时家奇门转盘茅山法',
      dunType: '',
      juNumber: '',
      notes: '',
    );
  }

  factory QimenBasicInfo.fromJson(Map<String, dynamic> json) {
    return QimenBasicInfo(
      name: json['name'] as String? ?? '',
      gender: json['gender'] as String? ?? '男',
      purpose: json['purpose'] as String? ?? '',
      question: json['question'] as String? ?? '',
      location: json['location'] as String? ?? '',
      dateTime: DateTime.tryParse(json['dateTime'] as String? ?? '') ?? DateTime.now(),
      calendarText: json['calendarText'] as String? ?? '',
      ganZhiText: json['ganZhiText'] as String? ?? '',
      jieQiText: json['jieQiText'] as String? ?? '',
      startMethod: json['startMethod'] as String? ?? '时家奇门转盘茅山法',
      dunType: json['dunType'] as String? ?? '',
      juNumber: json['juNumber'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
    );
  }

  final String name;
  final String gender;
  final String purpose;
  final String question;
  final String location;
  final DateTime dateTime;
  final String calendarText;
  final String ganZhiText;
  final String jieQiText;
  final String startMethod;
  final String dunType;
  final String juNumber;
  final String notes;

  QimenBasicInfo copyWith({
    String? name,
    String? gender,
    String? purpose,
    String? question,
    String? location,
    DateTime? dateTime,
    String? calendarText,
    String? ganZhiText,
    String? jieQiText,
    String? startMethod,
    String? dunType,
    String? juNumber,
    String? notes,
  }) {
    return QimenBasicInfo(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      purpose: purpose ?? this.purpose,
      question: question ?? this.question,
      location: location ?? this.location,
      dateTime: dateTime ?? this.dateTime,
      calendarText: calendarText ?? this.calendarText,
      ganZhiText: ganZhiText ?? this.ganZhiText,
      jieQiText: jieQiText ?? this.jieQiText,
      startMethod: startMethod ?? this.startMethod,
      dunType: dunType ?? this.dunType,
      juNumber: juNumber ?? this.juNumber,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'gender': gender,
      'purpose': purpose,
      'question': question,
      'location': location,
      'dateTime': dateTime.toIso8601String(),
      'calendarText': calendarText,
      'ganZhiText': ganZhiText,
      'jieQiText': jieQiText,
      'startMethod': startMethod,
      'dunType': dunType,
      'juNumber': juNumber,
      'notes': notes,
    };
  }
}
