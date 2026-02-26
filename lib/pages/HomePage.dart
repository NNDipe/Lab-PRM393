import 'package:flutter/material.dart';
import 'package:lab5/models/Movie.dart';
import 'package:lab5/pages/MovieDetail.dart';

class MovieHomeScreen extends StatelessWidget {
  const MovieHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'), // Tiêu đề theo yêu cầu
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: sampleMovies.length, // Lấy số lượng từ danh sách mẫu
        itemBuilder: (context, index) {
          final movie = sampleMovies[index];

          return ListTile(
            contentPadding: const EdgeInsets.all(10),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                movie.posterUrl,
                width: 60,
                height: 90,
                fit: BoxFit.cover,
                // Hiển thị ảnh Poster
              ),
            ),
            title: Text(
              movie.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Rating: ${movie.rating} ⭐ | ${movie.genres.join(', ')}'), // Hiển thị điểm số [cite: 7, 10]
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // BƯỚC QUAN TRỌNG: Điều hướng và truyền đối tượng Movie
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailScreen(movie: movie),
                ),
              );
            },
          );
        },
      ),
    );
  }
}