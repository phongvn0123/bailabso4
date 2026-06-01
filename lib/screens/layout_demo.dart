import 'package:flutter/material.dart';

class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> movies = [
      "Avatar",
      "Inception",
      "Interstellar",
      "Joker",

    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Exercise 3 - Layout Demo"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Section title
            const Center(
              child: Text(
                "Now Playing",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Subtitle
            const Text(
              "Popular Movies",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            // ListView phải đặt trong Expanded
            Expanded(
              child: ListView.builder(
                itemCount: movies.length,

                itemBuilder: (context, index) {

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),

                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            movies[index][0],
                          ),
                        ),

                        title: Text(
                          movies[index],
                        ),

                        subtitle: const Text(
                          "Sample description",
                        ),

                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}