import 'package:flutter_test/flutter_test.dart';
import 'package:novagym/main.dart';

void main() {
  testWidgets('Carga inicial de NovaGym', (WidgetTester tester) async {
    await tester.pumpWidget(const NovaGymApp());
  });
}