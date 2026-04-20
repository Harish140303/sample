import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

class TodoApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  Future<List<Todo>> fetchTodos() async {
    final res = await http.get(Uri.parse(baseUrl));
    final data = jsonDecode(res.body) as List;

    List<Todo> result = [];

    for (var i in data) 
    {
      result.add(Todo.fromJson(i));
    }

    return result;
  }

  Future<void> addTodo(String title) async {
    await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode({"title": title}),
      headers: {"Content-Type": "application/json"},
    );
  }

  Future<void> updateTodo(int id, String title) async {
    await http.patch(
      Uri.parse("$baseUrl/$id"),
      body: jsonEncode({"title": title}),
      headers: {"Content-Type": "application/json"},
    );
  }

  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}