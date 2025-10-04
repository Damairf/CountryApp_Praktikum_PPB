import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'detail.dart';

class HomePage extends StatefulWidget {
  final Function(Map<String, dynamic>) onToggleFavorite;
  final List<Map<String, dynamic>> favoriteCountries;

  const HomePage({
    super.key,
    required this.onToggleFavorite,
    required this.favoriteCountries,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Map<String, dynamic>>> countries;
  List<Map<String, dynamic>> _allCountries = [];
  List<Map<String, dynamic>> _filteredCountries = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    countries = fetchCountries();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<List<Map<String, dynamic>>> fetchCountries() async {
    final uri = Uri.parse('https://www.apicountries.com/countries');
    final request = await HttpClient().getUrl(uri);
    final response = await request.close();
    if (response.statusCode == 200) {
      final respBody = await response.transform(utf8.decoder).join();
      final List<dynamic> jsonData = jsonDecode(respBody);
      _allCountries = List<Map<String, dynamic>>.from(jsonData);
      _filteredCountries = _allCountries;
      return _allCountries;
    } else {
      throw Exception('Failed to load countries: ${response.statusCode}');
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredCountries = _allCountries
          .where(
            (c) => (c['name'] ?? '').toString().toLowerCase().contains(query),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Countries')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search countries...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: countries,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error:${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No countries found'));
                }

                final list = _filteredCountries;
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final country = list[i];
                    final isFavorite = widget.favoriteCountries.any(
                      (c) => c['name'] == country['name'],
                    );

                    return Card(
                      child: ListTile(
                        leading: country['flags']?['png'] != null
                            ? Image.network(country['flags']['png'], width: 50)
                            : const SizedBox(width: 50),
                        title: Text(country['name'] ?? 'N/A'),
                        subtitle: Text(country['region'] ?? 'N/A'),
                        trailing: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.star : Icons.star_border,
                            color: isFavorite ? Colors.yellow : null,
                          ),
                          onPressed: () => widget.onToggleFavorite(country),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailPage(country: country),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
