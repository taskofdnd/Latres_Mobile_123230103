import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/tv_show_model.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final Box favoriteBox = Hive.box('favorite_shows'); // 

    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Favorit")), // [cite: 31]
      body: ValueListenableBuilder(
        valueListenable: favoriteBox.listenable(),
        builder: (context, Box box, _) {
          if (box.isEmpty) {
            return const Center(child: Text("Belum ada series favorit."));
          }

          final favoriteItems = box.values.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: favoriteItems.length,
            itemBuilder: (context, index) {
              final rawItem = favoriteItems[index];
              // Konversi data Map Hive menjadi objek TvShowModel
              final TvShowModel show = TvShowModel.fromHive(Map<dynamic, dynamic>.from(rawItem));

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  leading: show.imageUrl != null
                      ? Image.network(show.imageUrl!, width: 50, fit: BoxFit.cover)
                      : const Icon(Icons.image),
                  title: Text(show.name),
                  subtitle: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(show.rating),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      box.deleteAt(index); // [cite: 33]
                    },
                  ),
                  onTap: () {
                    Navigator.push( // [cite: 34]
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(showId: show.id),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}