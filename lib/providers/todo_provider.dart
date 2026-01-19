import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/todo.dart';

final todoProvider = StreamProvider<List<Todo>>((ref) {
  return FirebaseFirestore.instance
      .collection('todos')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs
        .map((doc) => Todo.fromMap(doc.id, doc.data()))
        .toList();
  });
});
