import 'package:flutter/material.dart';
import 'package:lab5/models/Movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie; // Nhận đối tượng phim [cite: 54]

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)), // Hiển thị tiêu đề phim [cite: 16, 75]
      body: SingleChildScrollView( // Cho phép cuộn trang [cite: 55]
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Banner (Ảnh poster lớn)
            Stack(
              children: [
                Image.network(movie.posterUrl, width: double.infinity, height: 300, fit: BoxFit.cover),
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Text(movie.title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ),
              ],
            ),

            // 2. Genres (Thẻ thể loại)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Wrap(
                spacing: 8.0,
                children: movie.genres.map((genre) => Chip(label: Text(genre))).toList(),
              ),
            ),

            // 3. Overview (Nội dung phim) [cite: 19, 78]
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(movie.overview, style: const TextStyle(fontSize: 16)),
            ),

            // 4. Action Buttons [cite: 20, 79]
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(Icons.favorite_border, "Favorite"),
                _buildActionButton(Icons.star_border, "Rate"),
                _buildActionButton(Icons.share, "Share"),
              ],
            ),

            // 5. Trailer List [cite: 21, 80]
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Trailers", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            ListView.builder(
              shrinkWrap: true, // Quan trọng khi nằm trong SingleChildScrollView
              physics: const NeverScrollableScrollPhysics(),
              itemCount: movie.trailers.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.play_circle_fill),
                  title: Text(movie.trailers[index]),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget phụ cho nút hành động
  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        IconButton(icon: Icon(icon), onPressed: () {}),
        Text(label),
      ],
    );
  }
}