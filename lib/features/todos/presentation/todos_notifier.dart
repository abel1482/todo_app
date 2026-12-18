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
}

final todosProvider =
    NotifierProvider<TodosNotifier, List<Todo>>(TodosNotifier.new);