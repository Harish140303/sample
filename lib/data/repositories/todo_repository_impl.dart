import '../../domain/repositories/todo_repository.dart';
import '../models/todo_model.dart';
import '../services/todo_api_service.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoApiService apiService;

  TodoRepositoryImpl(this.apiService);

  @override
  Future<List<Todo>> getTodos() {
    return apiService.fetchTodos();
  }

  @override
  Future<void> addTodo(String title) {
    return apiService.addTodo(title);
  }

  @override
  Future<void> updateTodo(int id, String title) {
    return apiService.updateTodo(id, title);
  }

  @override
  Future<void> deleteTodo(int id) {
    return apiService.deleteTodo(id);
  }
}