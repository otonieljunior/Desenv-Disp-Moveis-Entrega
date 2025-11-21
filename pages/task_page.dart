import 'dart:math';
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/storage_service.dart';

class TasksPage extends StatefulWidget {
  final String dateIso;
  TasksPage({required this.dateIso});
  @override
  _TasksPageState createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> _all = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final loaded = StorageService.loadAll();
    setState(() {
      _all = loaded;
      _sort();
    });
  }

  void _sort() {
    
    _all.sort((a, b) {
      if (a.done != b.done) return (a.done ? 1 : 0) - (b.done ? 1 : 0);
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });
  }

  List<Task> get _tasksForDay => _all.where((t) => t.date == widget.dateIso).toList();

  Future _saveAll() async {
    await StorageService.saveAll(_all);
  }

  void _addTask(String title) {
    final id = Random().nextInt(1<<31).toString();
    final t = Task(id: id, title: title, done: false, date: widget.dateIso);
    setState(() {
      _all.add(t);
      _sort();
    });
    _saveAll();
  }

  void _toggleDone(Task t) {
    setState(() {
      t.done = !t.done;
      _sort();
    });
    _saveAll();
  }

  void _remove(Task t) {
    setState(() {
      _all.removeWhere((x) => x.id == t.id);
    });
    _saveAll();
  }

  Future _showAddDialog() async {
    final ctl = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Adicionar tarefa'),
        content: TextField(
          controller: ctl,
          autofocus: true,
          decoration: InputDecoration(hintText: 'Título da tarefa'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancelar')),
          ElevatedButton(onPressed: () {
            final text = ctl.text.trim();
            if (text.isNotEmpty) {
              _addTask(text);
              Navigator.pop(context);
            }
          }, child: Text('Adicionar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _tasksForDay;
    return Scaffold(
      appBar: AppBar(title: Text('Tarefas - ${widget.dateIso}')),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text('Dia ${widget.dateIso}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            if (tasks.isEmpty)
              Expanded(child: Center(child: Text('Nenhuma tarefa para este dia.'))),
            if (tasks.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (_, i) {
                    final t = tasks[i];
                    return Card(
                      child: ListTile(
                        leading: Checkbox(value: t.done, onChanged: (_) => _toggleDone(t)),
                        title: Text(t.title, style: TextStyle(decoration: t.done ? TextDecoration.lineThrough : null)),
                        trailing: IconButton(icon: Icon(Icons.delete), onPressed: () => _remove(t)),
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
