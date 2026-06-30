import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

  try {
    print('Fetching data from API...');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Data loaded successfully:');
      print('ID: ${data['id']}');
      print('Title: ${data['title']}');
      print('Body: ${data['body']}');
    } else {
      print('Failed to load data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred while fetching data: $e');
  }
}
