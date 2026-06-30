import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Module8Task2 extends StatefulWidget {
  const Module8Task2({super.key});

  @override
  State<Module8Task2> createState() => _Module8Task2State();
}

class _Module8Task2State extends State<Module8Task2> {
  final TextEditingController _noteController = TextEditingController();
  List<String> _notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notes = prefs.getStringList('user_notes') ?? [];
    });
  }

  Future<void> _saveNote() async {
    if (_noteController.text.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notes.add(_noteController.text);
    });
    await prefs.setStringList('user_notes', _notes);
    _noteController.clear();
  }

  Future<void> _deleteNote(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notes.removeAt(index);
    });
    await prefs.setStringList('user_notes', _notes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Local Notes App')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _noteController,
              decoration: InputDecoration(
                labelText: 'Enter a note',
                suffixIcon: IconButton(icon: const Icon(Icons.save), onPressed: _saveNote),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _notes.isEmpty
                  ? const Center(child: Text('No notes yet.'))
                  : ListView.builder(
                      itemCount: _notes.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(_notes[index]),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteNote(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
