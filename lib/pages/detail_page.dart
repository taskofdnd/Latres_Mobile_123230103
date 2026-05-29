import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../data/api_data_source.dart';
import '../models/tv_show_model.dart';

class DetailPage extends StatefulWidget {
  final int showId;
  const DetailPage({super.key, required this.showId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final Box _favoriteBox = Hive.box('favorite_shows'); // 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail")),
      body: FutureBuilder<TvShowModel>( // Menggunakan Model
        future: ApiDataSource.loadDetailShow(widget.showId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Data tidak ditemukan"));
          }

          final show = snapshot.data!;
          final String idString = show.id.toString();

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                show.imageUrl != null // [cite: 23]
                    ? Image.network(show.imageUrl!, width: double.infinity, height: 300, fit: BoxFit.cover)
                    : const SizedBox(height: 200, child: Center(child: Icon(Icons.image_not_supported))),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(show.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), // [cite: 24]
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(show.rating, style: const TextStyle(fontSize: 16)), // [cite: 25]
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("Genre: ${show.genres.join(', ')}", style: const TextStyle(color: Colors.grey)), // [cite: 26]
                      const SizedBox(height: 16),
                      
                      // Tombol Favorit (Hive)
                      ValueListenableBuilder(
                        valueListenable: _favoriteBox.listenable(),
                        builder: (context, Box box, _) {
                          bool fav = box.containsKey(idString);
                          return SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white, side: const BorderSide(color: Colors.red),
                                backgroundColor: fav ? Colors.red : Colors.transparent,
                              ),
                              icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
                              label: Text(fav ? "Hapus dari Favorit" : "Tambah ke Favorit"), // [cite: 28]
                              onPressed: () {
                                setState(() {
                                  if (fav) {
                                    box.delete(idString);
                                  } else {
                                    // Menyimpan ke Hive menggunakan Model Method
                                    box.put(idString, show.toHiveMap());
                                  }
                                });
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      const Text("Overview", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        show.summary.replaceAll(RegExp(r'<[^>]*>'), ''), // [cite: 27]
                        style: const TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}