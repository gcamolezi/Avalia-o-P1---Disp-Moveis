import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'pages/splash_page.dart';
import 'pages/login_page.dart';
import 'pages/create_account_page.dart';
import 'pages/forgot_password.dart';
import 'pages/home_page.dart';
import 'pages/simulados_page.dart';
import 'pages/materias_page.dart';
import 'pages/agenda_estudos_page.dart';
import 'pages/livros_page.dart';
import 'pages/desempenho_page.dart';
import 'pages/about_page.dart';
import 'pages/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);
  runApp(const OabApp());
}

class OabApp extends StatelessWidget {
  const OabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App OAB',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(),
        '/create-account': (context) => const CreateAccountPage(),
        '/forgot-password': (context) => const ForgotPasswordPage(),
        '/home': (context) => const HomePage(),
        '/simulados': (context) => const SimuladosPage(),
        '/materias': (context) => const MateriasPage(),
        '/agenda-estudos': (context) => const AgendaEstudosPage(),
        '/livros': (context) => const LivrosPage(),
        '/desempenho': (context) => const DesempenhoPage(),
        '/about': (context) => const AboutPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}