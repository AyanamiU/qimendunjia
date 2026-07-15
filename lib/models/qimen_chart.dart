import 'palace.dart';
import 'qimen_basic_info.dart';

class QimenChart {
  const QimenChart({
    required this.basicInfo,
    required this.palaces,
    required this.chartNotes,
    required this.updatedAt,
  });

  factory QimenChart.empty() {
    return QimenChart(
      basicInfo: QimenBasicInfo.empty(),
      palaces: defaultPalaces,
      chartNotes: '',
      updatedAt: DateTime.now(),
    );
  }

  factory QimenChart.fromJson(Map<String, dynamic> json) {
    final palacesJson = json['palaces'];
    final loadedPalaces = palacesJson is List
        ? palacesJson
            .whereType<Map>()
            .map((item) => Palace.fromJson(Map<String, dynamic>.from(item)))
            .toList()
        : <Palace>[];

    return QimenChart(
      basicInfo: QimenBasicInfo.fromJson(
        Map<String, dynamic>.from(json['basicInfo'] as Map? ?? const {}),
      ),
      palaces: loadedPalaces.length == 9 ? loadedPalaces : defaultPalaces,
      chartNotes: json['chartNotes'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? DateTime.now(),
    );
  }

  static const displayOrder = [4, 9, 2, 3, 5, 7, 8, 1, 6];

  static List<Palace> get defaultPalaces => [
        Palace.empty(index: 1, name: '坎', positionLabel: '坎一宫'),
        Palace.empty(index: 2, name: '坤', positionLabel: '坤二宫'),
        Palace.empty(index: 3, name: '震', positionLabel: '震三宫'),
        Palace.empty(index: 4, name: '巽', positionLabel: '巽四宫'),
        Palace.empty(index: 5, name: '中', positionLabel: '中五宫'),
        Palace.empty(index: 6, name: '乾', positionLabel: '乾六宫'),
        Palace.empty(index: 7, name: '兑', positionLabel: '兑七宫'),
        Palace.empty(index: 8, name: '艮', positionLabel: '艮八宫'),
        Palace.empty(index: 9, name: '离', positionLabel: '离九宫'),
      ];

  final QimenBasicInfo basicInfo;
  final List<Palace> palaces;
  final String chartNotes;
  final DateTime updatedAt;

  List<Palace> get palacesInDisplayOrder {
    return displayOrder
        .map((index) => palaces.firstWhere((palace) => palace.index == index))
        .toList(growable: false);
  }

  QimenChart copyWith({
    QimenBasicInfo? basicInfo,
    List<Palace>? palaces,
    String? chartNotes,
    DateTime? updatedAt,
  }) {
    return QimenChart(
      basicInfo: basicInfo ?? this.basicInfo,
      palaces: palaces ?? this.palaces,
      chartNotes: chartNotes ?? this.chartNotes,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  QimenChart updatePalace(Palace updatedPalace) {
    return copyWith(
      palaces: palaces
          .map((palace) => palace.index == updatedPalace.index ? updatedPalace : palace)
          .toList(growable: false),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'basicInfo': basicInfo.toJson(),
      'palaces': palaces.map((palace) => palace.toJson()).toList(),
      'chartNotes': chartNotes,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
