import 'package:flutter_test/flutter_test.dart';

import 'package:ui_android/main.dart';

void main() {
  testWidgets('Aplikasi membuka layar login', (WidgetTester tester) async {
    await tester.pumpWidget(SkinBalanceApp());
    expect(find.text('Masuk ke SkinBalance'), findsOneWidget);
  });
}
