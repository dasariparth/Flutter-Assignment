import 'package:flutter/material.dart';

class Module6Task3 extends StatefulWidget {
  const Module6Task3({super.key});

  @override
  State<Module6Task3> createState() => _Module6Task3State();
}

class _Module6Task3State extends State<Module6Task3> {
  final _formKey = GlobalKey<FormState>();
  
  String? _selectedCategory = 'Suggestion';
  bool _subscribeToNewsletter = false;
  final _feedbackController = TextEditingController();

  final List<String> _categories = ['Bug Report', 'Suggestion', 'Question', 'Other'];

  void _submitFeedback() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Feedback Submitted'),
          content: Text('Category: $_selectedCategory\nNewsletter: ${_subscribeToNewsletter ? "Yes" : "No"}'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _formKey.currentState!.reset();
                setState(() {
                  _subscribeToNewsletter = false;
                  _selectedCategory = 'Suggestion';
                });
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback Form')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: _categories.map((String category) {
                  return DropdownMenuItem(value: category, child: Text(category));
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedCategory = newValue;
                  });
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              const Text('Your Feedback', style: TextStyle(fontWeight: FontWeight.bold)),
              TextFormField(
                controller: _feedbackController,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: 'Enter your comments here...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Feedback cannot be empty';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CheckboxListTile(
                title: const Text('Subscribe to newsletter'),
                value: _subscribeToNewsletter,
                onChanged: (bool? value) {
                  setState(() {
                    _subscribeToNewsletter = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _submitFeedback,
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: const Text('SUBMIT FEEDBACK'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
