import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../utils/responsive.dart';

import '../widgets/movie_header.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/genre_chip_section.dart';
import '../widgets/sort_dropdown.dart';
import '../widgets/movie_card.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  String searchQuery = '';
  String selectedSort = 'A-Z';

  final List<String> genres = [
    'Action',
    'Drama',
    'Comedy',
    'Sci-Fi',
    'Adventure',
    'Animation',
  ];

  final Set<String> selectedGenres = {};

  void toggleGenre(String genre) {
    setState(() {
      if (selectedGenres.contains(genre)) {
        selectedGenres.remove(genre);
      } else {
        selectedGenres.add(genre);
      }
    });
  }

  List<Movie> get visibleMovies {
    List<Movie> movies = List.from(allMovies);

    if (searchQuery.isNotEmpty) {
      movies = movies.where((movie) {
        return movie.title
            .toLowerCase()
            .contains(searchQuery.toLowerCase());
      }).toList();
    }

    if (selectedGenres.isNotEmpty) {
      movies = movies.where((movie) {
        return movie.genres.any(
              (genre) => selectedGenres.contains(genre),
        );
      }).toList();
    }

    switch (selectedSort) {
      case 'A-Z':
        movies.sort((a, b) => a.title.compareTo(b.title));
        break;

      case 'Z-A':
        movies.sort((a, b) => b.title.compareTo(a.title));
        break;

      case 'Year':
        movies.sort((a, b) => b.year.compareTo(a.year));
        break;

      case 'Rating':
        movies.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return movies;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MovieHeader(),

              const SizedBox(height: 20),

              SearchBarWidget(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              GenreChipSection(
                genres: genres,
                selectedGenres: selectedGenres,
                onGenreSelected: toggleGenre,
              ),

              const SizedBox(height: 16),

              SortDropdown(
                selectedSort: selectedSort,
                onChanged: (value) {
                  setState(() {
                    selectedSort = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: Responsive.isTablet(context)
                    ? GridView.builder(
                  itemCount: visibleMovies.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return MovieCard(
                      movie: visibleMovies[index],
                    );
                  },
                )
                    : ListView.builder(
                  itemCount: visibleMovies.length,
                  itemBuilder: (context, index) {
                    return MovieCard(
                      movie: visibleMovies[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}