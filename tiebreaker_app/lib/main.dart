import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/decision_service.dart';
import 'screens/home_screen.dart';

void main() => runApp(const TiebreakerApp());

class TiebreakerApp extends StatelessWidget {
  const TiebreakerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DecisionService()),
      ],
      child: MaterialApp(
        title: 'Detective Decoder',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          // Conan's Suit Blue and Bowtie Red
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF003366),
            primary: const Color(0xFF003366),
            secondary: const Color(0xFFC41E3A), // Red bowtie accent
            background: const Color(0xFFF2F2F2),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF003366),
            foregroundColor: Colors.white,
            elevation: 4,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}