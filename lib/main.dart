import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/pages/splash_page.dart';

import 'pages/home_page.dart';
import 'providers/xo_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
      create: (_) => XoProvider(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {
        '/home': (_) => const HomePage(),
      },
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[900],
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blueAccent,
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(color: Colors.blueAccent),
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
          accentColor: Colors.pink,
        ).copyWith(
          secondary: Colors.pinkAccent,
        ),
      ),
      home: const SplashPage(),
    );
  }
}
