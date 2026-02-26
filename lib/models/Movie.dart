class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String overview;
  final List<String> genres;
  final double rating;
  final List<String> trailers;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.overview,
    required this.genres,
    required this.rating,
    required this.trailers,
  });
}

// Dữ liệu mẫu (Sample Data) đã sửa lỗi
List<Movie> sampleMovies = [
  Movie(
    id: 1,
    title: "Dune: Part Two",
    posterUrl: "https://i.redd.it/5938pz4qcsic1.jpeg",
    overview: "Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.",
    genres: ["Sci-Fi", "Adventure", "Drama"],
    rating: 8.6,
    trailers: ["Official Trailer #1", "IMAX Sneak Peek"],
  ),
  Movie(
    id: 2,
    title: "Deadpool & Wolverine",
    posterUrl: "https://i.redd.it/l0idqq1juq5d1.jpeg",
    overview: "The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission.",
    genres: ["Action", "Comedy"],
    rating: 8.3,
    trailers: ["Red Band Trailer", "Behind the Scenes"],
  ),
  Movie(
    id: 3,
    title: "Avatar",
    posterUrl: "https://i.redd.it/hpm2gmseoigg1.jpeg",
    overview: "A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following his orders and protecting the world he feels is his home.",
    genres: ["Action", "Adventure", "Sci-Fi"],
    rating: 7.6,
    trailers: ["Official Trailer", "Remastered Trailer"],
  ),
  Movie(
    id: 4,
    title: "Avatar: The Way of Water",
    posterUrl: "https://i.redd.it/z7tvnq7g3zmf1.jpeg",
    overview: "Jake Sully lives with his newfound family formed on the extrasolar moon Pandora. Once a familiar threat returns to finish what was previously started.",
    genres: ["Action", "Adventure", "Sci-Fi"],
    rating: 7.7,
    trailers: ["Official Teaser", "Final Trailer"],
  ),
  Movie(
    id: 5,
    title: "Avatar: Fire and Ash",
    posterUrl: "https://i.redd.it/mh6p8uizlaef1.jpeg",
    overview: "The third installment of the Avatar franchise will explore a new Na'vi culture known as the 'Ash People'.",
    genres: ["Action", "Adventure", "Sci-Fi"],
    rating: 8.8,
    trailers: ["D23 Teaser Announcement"],
  ),
  Movie(
    id: 6,
    title: "Zootopia",
    posterUrl: "https://images-na.ssl-images-amazon.com/images/I/51qTGgal8FL.jpg",
    overview: "In a city of anthropomorphic animals, a rookie bunny cop and a cynical con artist fox must work together to uncover a conspiracy.",
    genres: ["Animation", "Adventure", "Comedy"],
    rating: 7.7,
    trailers: ["Official Trailer", "Sloth Scene Teaser"],
  ),
  Movie(
    id: 7,
    title: "Godzilla x Kong: The New Empire",
    posterUrl: "https://m.media-amazon.com/images/M/MV5BMTY0N2MzODctY2ExYy00OWYxLTkyNDItMTVhZGIxZjliZjU5XkEyXkFqcGc@._V1_.jpg",
    overview: "Two ancient titans, Godzilla and Kong, clash in an epic battle as humans unravel their intertwined origins and connection to Skull Island's mysteries.",
    genres: ["Action", "Sci-Fi", "Adventure"],
    rating: 7.2,
    trailers: ["Official Trailer 1", "Rise of the Empire Trailer"],
  ),
  Movie(
    id: 8,
    title: "Inside Out 2",
    posterUrl: "https://i.redd.it/li9lt5lrgcqc1.jpeg",
    overview: "Teenager Riley's mind headquarters is undergoing a sudden demolition to make room for something entirely unexpected: new Emotions!",
    genres: ["Animation", "Family", "Adventure"],
    rating: 8.1,
    trailers: ["Official Trailer", "Meet Anxiety Trailer"],
  ),
  Movie(
    id: 9,
    title: "Kung Fu Panda 4",
    posterUrl: "https://i.redd.it/1ptxcb2rjw7c1.jpeg",
    overview: "Po is tapped to become the Spiritual Leader of the Valley of Peace, but first he must find and train a new Dragon Warrior.",
    genres: ["Animation", "Action", "Family"],
    rating: 7.1,
    trailers: ["Official Trailer 1", "Official Trailer 2"],
  ),
  Movie(
    id: 10,
    title: "Spider-Man: Across the Spider-Verse",
    posterUrl: "https://i.redd.it/5340uy7qfyr81.jpg",
    overview: "Miles Morales catapults across the Multiverse, where he encounters a team of Spider-People charged with protecting its very existence.",
    genres: ["Animation", "Action", "Adventure"],
    rating: 8.4,
    trailers: ["Official Trailer", "Spider-Society Reveal"],
  ),
];