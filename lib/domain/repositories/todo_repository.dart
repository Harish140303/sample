import '../../data/models/todo_model.dart';

abstract class TodoRepository 
{
  Future<List<Todo>> getTodos();
  Future<void> addTodo(String title);
  Future<void> updateTodo(int id, String title);
  Future<void> deleteTodo(int id);
}