import '../../data/models/todo_model.dart';
import '../../domain/repositories/todo_repository.dart';
import 'dart:math';

class TodoController {
  final TodoRepository repository;

  TodoController(this.repository);

  List<Todo> todos = [];

  Future<void> loadTodos() async {
    todos = await repository.getTodos();
  }

  Future<void> addTodo(String title) async {
    final newTodo = Todo(
      id: Random().nextInt(10000),
      title: title,
    );

    await repository.addTodo(title);

    todos.insert(0, newTodo);
  }

  Future<void> updateTodo(int id, String title) async {
    await repository.updateTodo(id, title);

    int index = -1;

    for (int i = 0; i < todos.length; i++) {
      if (todos[i].id == id) {
        index = i;
        break;
      }
    }

    if (index != -1) {
      todos[index] = Todo(id: id, title: title);
    }
  }

  Future<void> deleteTodo(int id) async {
    await repository.deleteTodo(id);

    for (int i = 0; i < todos.length; i++) {
      if (todos[i].id == id) {
      todos.removeAt(i);
      break;
    }
}
  }
}















// import '../../data/models/todo_model.dart';
// import '../../domain/repositories/todo_repository.dart';

// class TodoController {
//   final TodoRepository repository;

//   TodoController(this.repository);

//   List<Todo> todos = [];

//   bool isLoading = false;

//   Future<void> loadTodos() async {
//     isLoading = true;

//     final result = await repository.getTodos();
//     todos = result;

//     isLoading = false;
//   }

//   Future<void> addTodo(String title) async {
//     await repository.addTodo(title);
//     await loadTodos();
//   }

//   Future<void> updateTodo(int id, String title) async {
//     await repository.updateTodo(id, title);
//     await loadTodos();
//   }

//   Future<void> deleteTodo(int id) async {
//     await repository.deleteTodo(id);
//     await loadTodos();
//   }
// }