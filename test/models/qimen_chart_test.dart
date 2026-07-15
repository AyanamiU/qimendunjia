import 'package:flutter_test/flutter_test.dart';
import 'package:qimen/models/qimen_chart.dart';

void main() {
  test('empty chart has 9 palaces and stable display order', () {
    final chart = QimenChart.empty();

    expect(chart.palaces, hasLength(9));
    expect(chart.palacesInDisplayOrder.map((palace) => palace.index), [4, 9, 2, 3, 5, 7, 8, 1, 6]);
  });

  test('chart json round trip keeps palace values', () {
    final chart = QimenChart.empty().updatePalace(
      QimenChart.empty().palaces.first.copyWith(heavenStem: '戊', door: '休门'),
    );

    final restored = QimenChart.fromJson(chart.toJson());

    expect(restored.palaces.first.heavenStem, '戊');
    expect(restored.palaces.first.door, '休门');
  });
}
