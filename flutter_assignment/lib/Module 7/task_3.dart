import 'package:flutter/material.dart';

class Module7Task3 extends StatefulWidget {
  const Module7Task3({super.key});

  @override
  State<Module7Task3> createState() => _Module7Task3State();
}

class _Module7Task3State extends State<Module7Task3> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _movies = [];
  bool _isLoading = false;

  // Mock movie data for demonstration
  final List<Map<String, String>> _allMovies = [
    {'title': 'The Shawshank Redemption', 'year': '1994', 'poster': 'https://picsum.photos/200/300?random=1'},
    {'title': 'The Godfather', 'year': '1972', 'poster': 'https://picsum.photos/200/300?random=2'},
    {'title': 'The Dark Knight', 'year': '2008', 'poster': 'https://picsum.photos/200/300?random=3'},
    {'title': 'Pulp Fiction', 'year': '1994', 'poster': 'https://picsum.photos/200/300?random=4'},
    {'title': 'Inception', 'year': '2010', 'poster': 'https://picsum.photos/200/300?random=5'},
  ];

  void _searchMovies(String query) {
    if (query.isEmpty) {
      setState(() => _movies = []);
      return;
    }
    
    setState(() => _isLoading = true);
    
    // Simulate API delay
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _movies = _allMovies.where((m) => m['title']!.toLowerCase().contains(query.toLowerCase())).toList();
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for movies...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _searchMovies(_searchController.text),
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: _searchMovies,
            ),
          ),
          Expanded(
            child: _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : _movies.isEmpty 
                ? const Center(child: Text('No movies found. Try "The" or "Knight"'))
                : GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10,
                    ),
                    itemCount: _movies.length,
                    itemBuilder: (context, index) {
                      final movie = _movies[index];
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: Image.network(movie['poster']!, fit: BoxFit.cover, width: double.infinity)),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(movie['title']!, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1),
                            ),
                            Padding(padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0), child: Text(movie['year']!)),
                          ],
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
