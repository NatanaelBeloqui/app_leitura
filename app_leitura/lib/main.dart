// main.dart
import 'package:flutter/material.dart';
import 'screens/cadastro_screen.dart';

void main() {
  runApp(const AppLeitura());
}

class AppLeitura extends StatelessWidget {
  const AppLeitura({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de Leitura',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4A853),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CadastroScreen(),
    );
  }
}