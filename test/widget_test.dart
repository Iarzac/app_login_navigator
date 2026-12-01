import 'package:flutter_test/flutter_test.dart';
import 'package:app_login_navigator/main.dart';

void main() {
  testWidgets('Muestra la pantalla de login', (WidgetTester tester) async {
    await tester.pumpWidget(const MiAppLogin());

    expect(find.text('Inicio de Sesión'), findsOneWidget);
    expect(find.text('INGRESAR'), findsOneWidget);
  });
}
