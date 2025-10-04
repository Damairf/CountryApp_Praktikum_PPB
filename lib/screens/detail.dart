import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> country;
  const DetailPage({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(country['name'] ?? 'N/A')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (country['flags']?['png'] != null)
              Center(child: Image.network(country['flags']['png'], width: 200)),
            const SizedBox(height: 16),
            Text(
              'Name: ${country['name'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Capital: ${country['capital'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Region: ${country['region'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Population: ${country['population'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
