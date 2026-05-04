import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController controller = TextEditingController();
  bool isLoading = false;

  Future<void> _save() async {
    // VALIDASI
    if (controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Judul task tidak boleh kosong")),
      );
      return;
    }

    setState(() => isLoading = true);

    // DATA TASK BARU (INI YANG PENTING)
    final newTask = {
      "id": DateTime.now().millisecondsSinceEpoch,
      "title": controller.text,
      "completed": false,
    };

    // Panggil API (opsional / simulasi)
    await ApiService.addTask(controller.text);

    setState(() => isLoading = false);

    // KIRIM DATA KE HOME
    Navigator.pop(context, newTask);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Task"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ), // AppBar
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // INPUT
            TextField(
              controller: controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: "Judul Task",
                hintText: "Contoh: Belajar Flutter",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ), // InputDecoration
            ), // TextField
            const SizedBox(height: 20),
            
            // BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.all(14),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Simpan", style: TextStyle(color: Colors.white)),
              ), // ElevatedButton
            ), // SizedBox
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}