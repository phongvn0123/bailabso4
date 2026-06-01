import 'package:flutter/material.dart';
import 'screens/core_widgets_demo.dart';
import 'screens/input_controls_demo.dart';
import 'screens/layout_demo.dart';
import 'screens/scaffold_theme_demo.dart';
import 'screens/debug_fix_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  bool isDarkMode = false;

  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),

      themeMode:
      isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      home: HomePage(
        isDarkMode: isDarkMode,
        onThemeChanged: toggleTheme,
      ),
    );
  }
}

class HomePage extends StatelessWidget {

  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

Widget buildExerciseCard(
    BuildContext context,
    String title,
    Widget screen,
    ) {
  return Card(
    margin: const EdgeInsets.symmetric(
      vertical: 8,
    ),

    elevation: 2,

    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),

    child: ListTile(

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),

      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
      ),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => screen,
          ),
        );
      },
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lab 4 Flutter UI"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [

            buildExerciseCard(
              context,
              "Exercise 1 – Core Widgets Demo",
              const CoreWidgetsDemo(),
            ),

            buildExerciseCard(
              context,
              "Exercise 2 – Input Controls Demo",
              const InputControlsDemo(),
            ),

            buildExerciseCard(
              context,
              "Exercise 3 – Layout Demo",
              const LayoutDemo(),
            ),

            buildExerciseCard(
              context,
              "Exercise 4 – App Structure & Theme",
              ScaffoldThemeDemo(
                isDarkMode: isDarkMode,
                onThemeChanged: onThemeChanged,
              ),
            ),

            buildExerciseCard(
              context,
              "Exercise 5 – Common UI Fixes",
              const DebugFixDemo(),
            ),
          ],
        ),
      ),
    );
  }
}