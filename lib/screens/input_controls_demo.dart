import 'package:flutter/material.dart';

class InputControlsDemo extends StatefulWidget {
  const InputControlsDemo({super.key});

  @override
  State<InputControlsDemo> createState() => _InputControlsDemoState();
}

class _InputControlsDemoState extends State<InputControlsDemo> {

  double rating = 50;

  bool isActive = false;

  String selectedGenre = "None";

  DateTime? selectedDate;

  Future<void> pickDate() async {

    DateTime? picked = await showDatePicker(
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

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 2 - Input Controls"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                "Rating (Slider)",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Slider(
                value: rating,
                min: 0,
                max: 100,
                divisions: 100,
                label: rating.round().toString(),

                onChanged: (value) {
                  setState(() {
                    rating = value;
                  });
                },
              ),

              Text(
                "Current value: ${rating.round()}",
              ),

              const SizedBox(height: 20),

              const Text(
                "Active (Switch)",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "Is movie active?",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),

                  Switch(
                    value: isActive,
                    onChanged: (value) {
                      setState(() {
                        isActive = value;
                      });
                    },
                  ),
                ],
              ),

              /*Text(
                isActive
                    ? "Movie is active"
                    : "Movie is inactive",
              ),*/

              const SizedBox(height: 20),

              const Text(
                "Genre (RadioListTile)",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              RadioListTile(
                title: const Text("Action"),
                value: "Action",
                groupValue: selectedGenre,

                onChanged: (value) {
                  setState(() {
                    selectedGenre = value!;
                  });
                },
              ),

              RadioListTile(
                title: const Text("Comedy"),
                value: "Comedy",
                groupValue: selectedGenre,

                onChanged: (value) {
                  setState(() {
                    selectedGenre = value!;
                  });
                },
              ),

              Text(
                "Selected genre: $selectedGenre",
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton(
                  onPressed: pickDate,
                  child: const Text("Open Date Picker"),
                ),
              ),

              const SizedBox(height: 10),

              if (selectedDate != null)
                Center(
                  child: Text(
                    "Selected date: "
                        "${selectedDate!.day}/"
                        "${selectedDate!.month}/"
                        "${selectedDate!.year}",
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}