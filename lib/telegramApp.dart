import 'package:flutter/material.dart';
import 'homePage.dart';

class TelegramApp extends StatefulWidget {
  const TelegramApp({super.key});
  @override
  State<TelegramApp> createState() => _TelegramAppState();
}

class _TelegramAppState extends State<TelegramApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = 
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Telegram Drawer',
    themeMode: _themeMode,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color.fromARGB(255, 219, 219, 219),
      colorSchemeSeed: const Color(0xFF2AABEE),
      drawerTheme: const DrawerThemeData(
        backgroundColor: Colors.white,
      ),
    ),
    darkTheme: ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: const Color.fromARGB(255, 61, 64, 66),
      colorSchemeSeed: const Color(0xFF2AABEE),
    ),
    home: HomePage(
      onToggleTheme: toggleTheme, 
      themeMode: _themeMode),
   );
  }
}


  
