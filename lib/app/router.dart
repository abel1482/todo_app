import 'package:go_router/go_router.dart';

import '../features/todos/presentation/add_todo_screen.dart';
import '../features/todos/presentation/todo_details_screen.dart';
import '../features/todos/presentation/todo_list_screen.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const TodoListScreen(),
    ),
    GoRoute(
      path: '/add',
      builder: (context, state) => const AddTodoScreen(),
    ),
    GoRoute(
      path: '/todo/:id',
      builder: (context, state) =>
          TodoDetailsScreen(id: state.pathParameters['id']!),
    ),
  ],
);