import 'package:flutter/material.dart';
import 'package:nike/models/cart.dart';
import 'package:nike/models/purchase_history.dart';
import 'package:provider/provider.dart';
import 'pages/intro_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Cart()),
        ChangeNotifierProvider(create: (context) => PurchaseHistory()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark, // Apply dark mode globally
        primaryColor: Colors.black, // Black primary color for the app
        scaffoldBackgroundColor: Colors.black, // Black background for all screens
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF00FF00)), // Neon green for large text
          bodyMedium: TextStyle(color: Colors.white), // White for general text
          labelLarge: TextStyle(color: Colors.white70), // Muted white for labels/subtexts
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF00FF00), // Neon green buttons
            foregroundColor: Colors.black, // Black text in buttons
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Color(0xFF00FF00), // Neon green for active tabs
          unselectedItemColor: Colors.grey, // Grey for inactive tabs
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black, // Black background
          titleTextStyle: TextStyle(
            color: Color(0xFF00FF00), // Neon green for AppBar title
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Color(0xFF00FF00)), // Neon green for AppBar icons
        ),
      ),
      home: const IntroPage(), // The first page of your app
    );
  }
}
