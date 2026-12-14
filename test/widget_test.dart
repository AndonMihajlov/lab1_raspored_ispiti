import 'package:flutter_test/flutter_test.dart';

import 'package:lab1_raspored_ispiti/main.dart';

void main() {
  testWidgets('Почетниот екран го прикажува насловот и беџот',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.textContaining('Распоред за испити'), findsOneWidget);
    expect(find.text('Вкупно испити'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
  });
}
