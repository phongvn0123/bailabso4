class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  const Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

const List<Movie> allMovies = [
  Movie(
    title: 'Inception',
    year: 2010,
    genres: ['Action', 'Sci-Fi'],
    posterUrl: 'https://picsum.photos/200/300?random=1',
    rating: 8.8,
  ),
  Movie(
    title: 'Interstellar',
    year: 2014,
    genres: ['Drama', 'Sci-Fi'],
    posterUrl: 'https://picsum.photos/200/300?random=2',
    rating: 8.7,
  ),
  Movie(
    title: 'Avatar',
    year: 2009,
    genres: ['Action', 'Adventure'],
    posterUrl: 'https://picsum.photos/200/300?random=3',
    rating: 7.9,
  ),
  Movie(
    title: 'Toy Story',
    year: 1995,
    genres: ['Comedy', 'Animation'],
    posterUrl: 'https://picsum.photos/200/300?random=4',
    rating: 8.3,
  ),
];