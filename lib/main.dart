import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/counter_provider.dart';
import 'screens/home_screen.dart';

/// Main entry point of the application
void main() {
  runApp(const MyApp());
}

/// Root widget of the application
/// 
/// Wraps the app with ChangeNotifierProvider to make CounterProvider
/// available throughout the widget tree
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Create an instance of CounterProvider
      create: (context) => CounterProvider(),
      child: MaterialApp(
        title: 'Provider Counter App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
