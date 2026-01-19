class Todo {
  final String id;
  final String title;

  Todo({required this.id, required this.title});

  factory Todo.fromMap(String id, Map<String, dynamic> data) {
    return Todo(
      id: id,
      title: data['title'],
    );
  }
}
