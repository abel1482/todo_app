import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'todos_notifier.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('My To-Dos')),
      body: todos.isEmpty
          ? const Center(child: Text('No to-dos yet. Tap + to add one.'))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return Dismissible(
                  key: ValueKey(todo.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: cs.errorContainer,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    child: Icon(Icons.delete, color: cs.onErrorContainer),
                  ),
                  onDismissed: (_) {
                    final notifier = ref.read(todosProvider.notifier);
                    notifier.remove(todo.id);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text('"${todo.title}" deleted'),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () => notifier.insertAt(index, todo),
                          ),
                        ),
                      );
                  },
                               child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) =>
                          ref.read(todosProvider.notifier).toggle(todo.id),
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: todo.isCompleted ? cs.outline : null,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Delete',
                      onPressed: () {
                        final notifier = ref.read(todosProvider.notifier);
                        notifier.remove(todo.id);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              content: Text('"${todo.title}" deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () =>
                                    notifier.insertAt(index, todo),
                              ),
                            ),
                          );
                      },
                    ),
                    onTap: () => context.push('/todo/${todo.id}'),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}