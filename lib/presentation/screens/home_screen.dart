import 'package:flutter/material.dart';
import '../../data/services/todo_api_service.dart';
import '../../data/repositories/todo_repository_impl.dart';
import '../controllers/todo_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TodoController controller;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    controller = TodoController(
      TodoRepositoryImpl(TodoApiService()),
    );

    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
    });

    await controller.loadTodos();

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> refreshUI() async {
    setState(() {});
  }

  void showInputDialog({String? oldTitle, int? id}) {
    final controllerText = TextEditingController(text: oldTitle);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(id == null ? "Add Task" : "Edit Task"),
        content: TextField(
          controller: controllerText,
          decoration: const InputDecoration(
            hintText: "Enter task title",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              if (controllerText.text.isEmpty) return;

              if (id == null) {
                await controller.addTodo(controllerText.text,);
              } else {
                await controller.updateTodo(id, controllerText.text);
              }

              refreshUI();
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todos = controller.todos;

    return Scaffold(
      appBar: AppBar(title: const Text("Task Manager")),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : todos.isEmpty
              ? const Center(child: Text("No tasks found"))
              : ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final item = todos[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      child: ListTile(
                        title: Text(item.title),
                        subtitle: Text("ID: ${item.id}"),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue,),
                              onPressed: () {
                                showInputDialog(
                                  oldTitle: item.title,
                                  id: item.id,
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await controller.deleteTodo(item.id);
                                refreshUI();
                              },
                            ),

                          ],
                        ), 
                        
                      ),
                    );
                  },
                ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showInputDialog();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}