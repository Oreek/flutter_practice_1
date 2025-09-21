import 'package:flutter/material.dart';
import 'package:msc_1/screens/home_screen.dart';

void main() {
}



class MyApp extends StatelessWidget {
    const MyApp({super.key});
}
@override
Widget build(BuildContext context) {
    return MaterialApp( // material and other is cupertino
      title: 'To-Do Practice',
      theme: ThemeData(
        primarySwatch: Colors.red,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrangeAccent,
          foregroundColor: Colors.white,
          elevation: 4,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.deepOrangeAccent,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}