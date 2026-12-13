import 'package:flutter_test/flutter_test.dart';
import 'package:share_it/app.dart';

void main() {
  testWidgets('Ecrã inicial mostra as opções de entrada', (tester) async {
    await tester.pumpWidget(const ShareItApp());

    expect(find.text('Share IT'), findsOneWidget);
    expect(find.text('Criar conta'), findsOneWidget);
    expect(find.text('Já tenho conta'), findsOneWidget);
  });

  testWidgets('Iniciar sessão mostra o formulário', (tester) async {
    await tester.pumpWidget(const ShareItApp());

    await tester.tap(find.text('Já tenho conta'));
    await tester.pumpAndSettle();

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Palavra-passe'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}
