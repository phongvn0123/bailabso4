import 'package:flutter/material.dart';

class DebugFixDemo extends StatefulWidget {
  const DebugFixDemo({super.key});

  @override
  State<DebugFixDemo> createState() => _DebugFixDemoState();
}

class _DebugFixDemoState extends State<DebugFixDemo> {

  final List<String> movies = [
    "Movie A",
    "Movie B",
    "Movie C",
    "Movie D",
  ];

  // Fix 3: setState()
  int counter = 0;

  // Fix 4: DatePicker with valid BuildContext
  DateTime? selectedDate;

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  void increaseCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Exercise 5 – Common UI Fixes",
        ),
      ),

      // Fix 2: Prevent overflow
      body: SingleChildScrollView(
        child: SizedBox(
          height: 700,

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(
                  "Correct ListView inside Column using Expanded",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // Fix 1: ListView inside Column
                Expanded(
                  child: ListView.builder(
                    itemCount: movies.length,

                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.movie),
                        title: Text(movies[index]),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}