import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'todo_db.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE todos(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, isDone INTEGER)',
        );
      },
    );
  }

  Future<int> insertTodo(Map<String, dynamic> todo) async {
    Database db = await database;
    return await db.insert('todos', todo);
  }

  Future<List<Map<String, dynamic>>> getTodos() async {
    Database db = await database;
    return await db.query('todos');
  }

  Future<int> updateTodo(Map<String, dynamic> todo) async {
    Database db = await database;
    return await db.update('todos', todo, where: 'id = ?', whereArgs: [todo['id']]);
  }

  Future<int> deleteTodo(int id) async {
    Database db = await database;
    return await db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }
}

class Module8Task1 extends StatefulWidget {
  const Module8Task1({super.key});

  @override
  State<Module8Task1> createState() => _Module8Task1State();
}

class _Module8Task1State extends State<Module8Task1> {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> _todos = [];

  @override
  void initState() {
    super.initState();
    _refreshTodos();
  }

  void _refreshTodos() async {
    final data = await _dbHelper.getTodos();
    setState(() => _todos = data);
  }

  void _addTodo() async {
    if (_controller.text.isEmpty) return;
    await _dbHelper.insertTodo({'title': _controller.text, 'isDone': 0});
    _controller.clear();
    _refreshTodos();
  }

  void _toggleTodo(Map<String, dynamic> todo) async {
    await _dbHelper.updateTodo({
      'id': todo['id'],
      'title': todo['title'],
      'isDone': todo['isDone'] == 0 ? 1 : 0,
    });
    _refreshTodos();
  }

  void _deleteTodo(int id) async {
    await _dbHelper.deleteTodo(id);
    _refreshTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SQLite To-Do List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(controller: _controller, decoration: const InputDecoration(labelText: 'New Task')),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: _addTodo),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo['isDone'] == 1,
                    onChanged: (val) => _toggleTodo(todo),
                  ),
                  title: Text(todo['title'], style: TextStyle(decoration: todo['isDone'] == 1 ? TextDecoration.lineThrough : null)),
                  trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => _deleteTodo(todo['id'])),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
