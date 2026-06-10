import 'package:apps/providers/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil daftar produk favorit dari provider
    final favoriteProvider = context.watch<FavoriteProvider>();
    final favoriteList = favoriteProvider.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Barang Favorit')),
      body: favoriteList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada barang favorit.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: favoriteList.length,
              itemBuilder: (context, index) {
                final product = favoriteList[index];

                return ListTile(
                  leading: Image.network(
                    product
                        .thumbnail, // Sesuaikan dengan nama variabel di model Product-mu (misal: image / imageUrl)
                    width: 50,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
                  ),
                  title: Text(product.title),
                  subtitle: Text('Rp ${product.price}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Menghapus item dari favorit langsung lewat halaman ini
                      context.read<FavoriteProvider>().toggleFavorite(product);
                    },
                  ),
                );
              },
            ),
    );
  }
}
