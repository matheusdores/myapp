import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final List<String> _notes = []; // lista de notas armazenadas em memória
  final TextEditingController _controller = TextEditingController();

  void _addNote() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nova nota"),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Digite o conteúdo da nota...",
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // fecha o diálogo
                _controller.clear();
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                final text = _controller.text.trim();
                if (text.isNotEmpty) {
                  setState(() {
                    _notes.add(text);
                  });
                }
                Navigator.pop(context);
                _controller.clear();
              },
              child: const Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  void _editNote(int index) {
    _controller.text = _notes[index];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Editar nota"),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Edite o conteúdo...",
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _controller.clear();
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                final text = _controller.text.trim();
                if (text.isNotEmpty) {
                  setState(() {
                    _notes[index] = text;
                  });
                }
                Navigator.pop(context);
                _controller.clear();
              },
              child: const Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  void _deleteNote(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Excluir nota"),
        content: const Text("Tem certeza que deseja excluir esta nota?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _notes.removeAt(index);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Excluir"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bloco de Notas"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _addNote,
          ),
        ],
      ),
      body: _notes.isEmpty
          ? const Center(
              child: Text(
                "Nenhuma nota adicionada ainda.",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(_notes[index]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _editNote(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteNote(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
