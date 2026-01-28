import 'package:flutter/material.dart';
import 'package:projeto_gastronomia_ficha/pages/homePage.dart';
import 'package:projeto_gastronomia_ficha/pages/loginPage.dart';
import 'package:projeto_gastronomia_ficha/pages/cadastroPage.dart';
import 'package:projeto_gastronomia_ficha/pages/inicialPage.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const Homepage(),
        '/login': (context) => const LoginPage(),
        '/cadastro': (context) => const CadastroPage(),
        '/inicial': (context) => const InicialPage(),
      },
    );
  }
}


