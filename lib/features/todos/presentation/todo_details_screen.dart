import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'todos_notifier.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final matches = todos.where((t) => t.id == id);

    if (matches.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('To-do not found.')),
      );
    }

    final todo = matches.first;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(todo.title, style: tt.headlineSmall),
            const SizedBox(height: 16),
            Text(
              todo.description.isEmpty ? 'No description.' : todo.description,
              style: tt.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}