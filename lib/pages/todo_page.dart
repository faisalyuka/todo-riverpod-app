import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/todo_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TodoPage extends ConsumerWidget {
  TodoPage({super.key});
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todoAsync = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Todo Mahasiswa')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: 'Nama Tugas'),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              FirebaseFirestore.instance.collection('todos').add({
                'title': controller.text,
              });
              controller.clear();
            },
            child: const Text('Simpan'),
          ),
          Expanded(
            child: todoAsync.when(
              data: (todos) => ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(todos[index].title),
                  );
                },
              ),
              loading: () => const CircularProgressIndicator(),
              error: (e, _) => Text(e.toString()),
            ),
          ),
        ],
      ),
    );
  }
}
