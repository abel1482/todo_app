import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/todo.dart';

class TodosNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => const [];

  void add(String title, String description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
    );
    // Newest first
    state = [todo, ...state];
  }

  void toggle(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
  }

  void remove(String id) {
    state = [
      for (final t in state)
        if (t.id != id) t,
    ];
  }

  void insertAt(int index, Todo todo) {
    final list = [...state];
    list.insert(index.clamp(0, list.length), todo);
    state = list;
  }
}

final todosProvider =
    NotifierProvider<TodosNotifier, List<Todo>>(TodosNotifier.new);