import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class Task {
  String id; String title; String priority; bool isDone;
  Task({required this.id, required this.title, required this.priority, this.isDone = false});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.isEmpty) return;
    setState(() {
      _tasks.add(Task(id: const Uuid().v4(), title: _controller.text, priority: 'عادية'));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة المهام')), 
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16.0), child: TextField(controller: _controller, decoration: const InputDecoration(labelText: 'مهمة جديدة', border: OutlineInputBorder()), onSubmitted: (_) => _addTask())),
        Expanded(child: ListView.builder(itemCount: _tasks.length, itemBuilder: (context, index) => ListTile(title: Text(_tasks[index].title), leading: Checkbox(value: _tasks[index].isDone, onChanged: (val) => setState(() => _tasks[index].isDone = val!)), trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => setState(() => _tasks.removeAt(index))))))
      ]),
      floatingActionButton: FloatingActionButton(onPressed: _addTask, child: const Icon(Icons.add)),
    );
  }
}