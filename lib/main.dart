import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosListPage(),
    );
  }
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  static const List<Kos> kosList = [
    Kos(
      id: 'melati',
      name: 'Kos Melati',
      location: 'Depok',
      monthlyPrice: 'Rp800.000',
    ),
    Kos(
      id: 'mawar',
      name: 'Kos Mawar',
      location: 'Jakarta Selatan',
      monthlyPrice: 'Rp1.200.000',
    ),
    Kos(
      id: 'anggrek',
      name: 'Kos Anggrek',
      location: 'Bandung',
      monthlyPrice: 'Rp950.000',
    ),
    Kos(
      id: 'kenanga',
      name: 'Kos Kenanga',
      location: 'Yogyakarta',
      monthlyPrice: 'Rp700.000',
    ),
    Kos(
      id: 'cempaka',
      name: 'Kos Cempaka',
      location: 'Surabaya',
      monthlyPrice: 'Rp1.000.000',
    ),
    Kos(
      id: 'flamboyan',
      name: 'Kos Flamboyan',
      location: 'Semarang',
      monthlyPrice: 'Rp750.000',
    ),
  ];

  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteKosIds = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    final filteredKos = kosList.where((kos) {
      return kos.name.toLowerCase().contains(normalizedQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration:
                  const InputDecoration(
                    labelText: 'Cari nama kos',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ).copyWith(
                    suffixIcon: _searchQuery.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Hapus pencarian',
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                            icon: const Icon(Icons.clear),
                          ),
                  ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: filteredKos.isEmpty
                ? const Center(child: Text('Kos tidak ditemukan'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredKos.length,
                    itemBuilder: (context, index) {
                      final kos = filteredKos[index];
                      final isFavorite = _favoriteKosIds.contains(kos.id);

                      return Card(
                        key: ValueKey(kos.id),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      kos.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: isFavorite
                                        ? 'Hapus dari favorit'
                                        : 'Tambah ke favorit',
                                    onPressed: () {
                                      setState(() {
                                        if (isFavorite) {
                                          _favoriteKosIds.remove(kos.id);
                                        } else {
                                          _favoriteKosIds.add(kos.id);
                                        }
                                      });
                                    },
                                    icon: Icon(
                                      isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFavorite ? Colors.red : null,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Expanded(child: Text(kos.location)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('${kos.monthlyPrice} / bulan'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.name,
    required this.location,
    required this.monthlyPrice,
  });

  final String id;
  final String name;
  final String location;
  final String monthlyPrice;
}
