
import 'package:flutter_test/flutter_test.dart';
import 'package:laboratorio_escenico/main.dart';

void main() {
  testWidgets(
    'Verificar la pantalla de inicio',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(
        find.text('¡Bienvenido!'),
        findsOneWidget,
      );
    },
  );
}
