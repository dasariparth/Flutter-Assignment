import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Module7Task2 extends StatefulWidget {
  const Module7Task2({super.key});

  @override
  State<Module7Task2> createState() => _Module7Task2State();
}

class _Module7Task2State extends State<Module7Task2> {
  List<dynamic> _articles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  Future<void> _fetchNews() async {
    // Simulating news fetch using JSONPlaceholder as a fallback
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          _articles = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Feed')),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: _articles.length,
            itemBuilder: (context, index) {
              final item = _articles[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(item['body'], maxLines: 2, overflow: TextOverflow.ellipsis),
                  onTap: () {
                    // Show full news in a dialog
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(item['title']),
                        content: Text(item['body']),
                        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
                      ),
                    );
                  },
                ),
              );
            },
          ),
    );
  }
}
