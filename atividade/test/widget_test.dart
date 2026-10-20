import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:atividade/main.dart';

void main() {
  testWidgets('abre a tela inicial', (tester) async {
    await tester.pumpWidget(MaterialApp(home: TelaInicial()));
    expect(find.text("Atividade"), findsOneWidget);
  });
}
