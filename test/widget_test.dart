import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:qimen/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('app starts with qimen title', (WidgetTester tester) async {
    await tester.pumpWidget(const QimenApp());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('奇门遁甲排盘解盘'), findsOneWidget);
    expect(find.text('基础信息'), findsOneWidget);
  });
}
