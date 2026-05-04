import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typicode.com/todos";

  static Future<List<Task>> getTasks() async {
    final res = await http.get(Uri.parse(baseUrl));

    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      // Kita ambil 20 data aja biar nggak kepenuhan
      return data.take(20).map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load tasks");
    }
  }

  static Future<void> addTask(String title) async {
    await http.post(
      Uri.parse(baseUrl),
      body: json.encode({"title": title, "completed": false}),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<void> updateTask(int id, String title, bool completed) async {
    await http.put(
      Uri.parse("$baseUrl/$id"),
      body: json.encode({"completed": completed}),
      headers: {"Content-Type": "application/json"},
    );
  }

  static Future<void> deleteTask(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}