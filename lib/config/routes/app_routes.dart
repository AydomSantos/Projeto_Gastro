import 'package:flutter/material.dart';
import '../../presentation/pages/home/homePage.dart';
import '../../presentation/pages/auth/loginPage.dart';
import '../../presentation/pages/auth/cadastroPage.dart';
import '../../presentation/pages/inicial/inicialPage.dart';

class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String cadastro = '/cadastro';
  static const String inicial = '/inicial';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const Homepage(),
      login: (context) => const LoginPage(),
      cadastro: (context) => const CadastroPage(),
      inicial: (context) => const InicialPage(),
    };
  }
}
