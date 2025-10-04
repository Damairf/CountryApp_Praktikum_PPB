import 'package:flutter/material.dart';
import 'detail.dart';

class FavoritePage extends StatelessWidget {
  final List<Map<String, dynamic>> favoriteCountries;
  final Function(Map<String, dynamic>) onToggleFavorite;

  const FavoritePage({
    super.key,
    required this.favoriteCountries,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    if (favoriteCountries.isEmpty) {
      return const Center(child: Text('No favorite countries'));
    }
    return ListView.builder(
      itemCount: favoriteCountries.length,
      itemBuilder: (context, i) {
        final country = favoriteCountries[i];
        return Card(
          child: ListTile(
            leading: country['flags']?['png'] != null
                ? Image.network(country['flags']['png'], width: 50)
                : const SizedBox(width: 50),
            title: Text(country['name'] ?? 'N/A'),
            subtitle: Text(country['region'] ?? 'N/A'),
            trailing: IconButton(
              icon: const Icon(Icons.star, color: Colors.yellow),
              onPressed: () => onToggleFavorite(country),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(country: country),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
