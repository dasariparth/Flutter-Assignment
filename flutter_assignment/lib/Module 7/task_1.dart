import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Module7Task1 extends StatefulWidget {
  const Module7Task1({super.key});

  @override
  State<Module7Task1> createState() => _Module7Task1State();
}

class _Module7Task1State extends State<Module7Task1> {
  String _weather = 'Loading...';
  double? _temp;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    // Using Open-Meteo API (Free, no key required)
    // London coordinates for example
    final url = Uri.parse('https://api.open-meteo.com/v1/forecast?latitude=51.5074&longitude=-0.1278&current_weather=true');
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _temp = data['current_weather']['temperature'];
          _weather = 'London: ${_temp}°C';
          _isLoading = false;
        });
      } else {
        setState(() {
          _weather = 'Failed to load weather';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _weather = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Center(
        child: _isLoading 
          ? const CircularProgressIndicator()
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wb_sunny, size: 80, color: Colors.orange),
                const SizedBox(height: 20),
                Text(_weather, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() => _isLoading = true);
                    _fetchWeather();
                  },
                  child: const Text('Refresh'),
                ),
              ],
            ),
      ),
    );
  }
}
