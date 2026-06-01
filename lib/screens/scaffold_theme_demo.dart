import 'package:flutter/material.dart';

class ScaffoldThemeDemo extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const ScaffoldThemeDemo({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ScaffoldThemeDemo> createState() =>
      _ScaffoldThemeDemoState();
}

class _ScaffoldThemeDemoState
    extends State<ScaffoldThemeDemo> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Exercise 4 - App Structure",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  "Dark Mode",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Switch(
                  value: widget.isDarkMode,

                  onChanged: (value) {
                    widget.onThemeChanged(value);
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            const Spacer(flex: 8),

            const Center(
              child: Text(
                "This is a simple screen with theme toggle.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            ),

            const Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}