// Projeto base para a atividade.
// Troque a TelaInicial pelo que o enunciado pedir.

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    title: 'Atividade',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.indigo),
    home: TelaInicial(),
  ));
}

class TelaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Atividade")),
      body: Center(
        child: Text("Pronto para começar!", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
