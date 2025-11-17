import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform, exit;
import 'package:poko/screens/login.dart';

class Activity {
  final int id;
  final String title;
  final DateTime date;
  final int priority; // 1 = high, 2 = normal, 3 = low
  final String description;

  Activity({
    required this.id,
    required this.title,
    required this.date,
    this.priority = 2,
    this.description = '',
  });
}

class ActivityListRecordScreen extends StatefulWidget {
  const ActivityListRecordScreen({Key? key}) : super(key: key);

  @override
  State<ActivityListRecordScreen> createState() =>
      _ActivityListRecordScreenState();
}

class _ActivityListRecordScreenState extends State<ActivityListRecordScreen> {
  final List<Activity> _notes = [
    Activity(
      id: 1,
      title: 'Tender la cama',
      date: DateTime.now().subtract(const Duration(days: 1)),
      priority: 2,
      description: 'Recordar usar las sábanas nuevas',
    ),
    Activity(
      id: 2,
      title: 'Pasear al perro',
      date: DateTime.now().subtract(const Duration(hours: 3)),
      priority: 1,
      description: 'Llevar bolsa para recoger desechos',
    ),
    Activity(
      id: 3,
      title: 'Regar las plantas',
      date: DateTime.now(),
      priority: 3,
      description: 'Especialmente las rosas del jardín',
    ),
  ];
  int _nextId = 4;

  String _formatDate(DateTime dt) {
    final d = dt.toLocal();
    return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  Color _priorityColor(int priority) {
    switch (priority) {
      case 1:
        return Colors.redAccent;
      case 3:
        return Colors.green;
      default:
        return Colors.orangeAccent;
    }
  }

  void _addNote(String title, String description, {int priority = 2}) {
    setState(() {
      _notes.insert(
        0,
        Activity(
          id: _nextId++,
          title: title,
          description: description,
          date: DateTime.now(),
          priority: priority,
        ),
      );
    });
  }

  void _deleteNote(int id) {
    setState(() {
      _notes.removeWhere((n) => n.id == id);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Actividad eliminada')));
  }

  Future<void> _showAddDialog() async {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();
    int priority = 2;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nueva Actividad'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Titulo'),
              autofocus: true,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: 'Descripción'),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              value: priority,
              items: const [
                DropdownMenuItem(value: 1, child: Text('Alta')),
                DropdownMenuItem(value: 2, child: Text('Normal')),
                DropdownMenuItem(value: 3, child: Text('Baja')),
              ],
              onChanged: (v) => priority = v ?? 2,
              decoration: const InputDecoration(labelText: 'Prioridad'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final title = titleController.text.trim();
              final description = descriptionController.text.trim();
              if (title.isNotEmpty) {
                _addNote(title, description, priority: priority);
                Navigator.of(context).pop();
              }
            },
            child: const Text('Añadir'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(Activity note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar actividad'),
        content: Text('Eliminar "${note.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmed == true) _deleteNote(note.id);
  }

  void _logout() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }

  void _exitApp() {
    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else {
      exit(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actividades Pendientes'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                _logout();
              } else if (value == 'exit') {
                _exitApp();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'logout', child: Text('Cerrar sesión')),
              PopupMenuItem(value: 'exit', child: Text('Salir')),
            ],
          ),
        ],
      ),
      body: _notes.isEmpty
          ? const Center(
              child: Text('Aún no hay notas. Pulsa + para añadir una.'),
            )
          : ListView.separated(
              itemCount: _notes.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final note = _notes[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _priorityColor(note.priority),
                    child: Text(
                      note.title.isNotEmpty ? note.title[0].toUpperCase() : '?',
                    ),
                  ),
                  title: Text(note.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(note.description),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(note.date),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _confirmDelete(note),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Tapped "${note.title}"')),
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
