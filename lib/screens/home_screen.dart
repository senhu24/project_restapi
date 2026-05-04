import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'edit_task_screen.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  List<Task> filteredTasks = [];
  bool isLoading = true;

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await ApiService.getTasks();
    setState(() {
      tasks = data;
      filteredTasks = data;
      isLoading = false;
    });
  }

  void _search(String keyword) {
    final result = tasks.where((task) {
      return task.title.toLowerCase().contains(keyword.toLowerCase());
    }).toList();

    setState(() {
      filteredTasks = result;
    });
  }

  Future<void> _refresh() async {
    await _loadData();
  }

  void _deleteTask(int id) {
    setState(() {
      tasks.removeWhere((t) => t.id == id);
      filteredTasks.removeWhere((t) => t.id == id);
    });
  }

  void _toggleTask(int id, bool value) {
    setState(() {
      tasks = tasks.map((t) {
        if (t.id == id) {
          return Task(id: t.id, title: t.title, completed: value);
        }
        return t;
      }).toList();
      _search(searchController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text("Task Manager"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          // TERIMA DATA TASK BARU
          final result = await Navigator.pushNamed(context, '/add');
          if (result != null && result is Map<String, dynamic>) {
            final newTask = Task(
              id: result['id'],
              title: result['title'],
              completed: result['completed'],
            );
            setState(() {
              tasks.insert(0, newTask);
              _search(searchController.text);
            });
          }
        },
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // SEARCH
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: searchController,
                      onChanged: _search,
                      decoration: const InputDecoration(
                        hintText: "Cari task...",
                        border: InputBorder.none,
                        icon: Icon(Icons.search),
                      ),
                    ),
                  ),
                  // HEADER
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.deepPurple, Colors.purpleAccent],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      "Total Task: ${filteredTasks.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // LIST
                  ...filteredTasks.map((task) {
                    return TaskCard(
                      task: task,
                      onTap: () async {
                        // EDIT
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditTaskScreen(task: task),
                          ),
                        );
                        if (result == true) _refresh();
                      },
                      onDelete: () {
                        // DELETE
                        _deleteTask(task.id);
                      },
                      onToggle: (val) {
                        // TOGGLE
                        _toggleTask(task.id, val!);
                      },
                    );
                  }).toList(),
                ],
              ),
            ),
    );
  }
}