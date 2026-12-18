import 'package:flutter/material.dart';

import '../models/task.dart';
import 'add_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _tasks = [Task('Read T4 notes')];

  Future<void> _openAdd() async {
    final task = await Navigator.push(
      context,
      MaterialPageRoute<Task>(builder: (_) => const AddScreen()),
    );
    if (!mounted || task == null) return;
    setState(() => _tasks.add(task));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L4 · 67116046')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: [
          for (final t in _tasks)
            ListTile(
              title: Text(t.title),
              subtitle: Text(t.status),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
