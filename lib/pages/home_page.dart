import 'package:flutter/material.dart';
import 'package:hive_setup_tut/comp/todo_bottom_sheet.dart';
import 'package:hive_setup_tut/database/todo_database.dart';
import 'package:hive_setup_tut/model/todo_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TodoDatabase db = TodoDatabase();
  final TextEditingController _controller = TextEditingController();

  void addNewTask() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      builder: (context) {
        return TodoBottomSheet(
          title: "Add New Task",
          buttonTitle: "Add Task",
          controller: _controller,
          onPressed: () {
            TodoModel newTodo = TodoModel(
              id: DateTime.now().millisecondsSinceEpoch,
              title: _controller.text,
              createdAt: DateTime.now(),
            );

            setState(() {
              if (_controller.text.isNotEmpty) {
                db.addTodo(newTodo);
              }
            });
            _controller.clear();
            Navigator.pop(context);
          },
          onCancel: () {
            setState(() {
              _controller.clear();
              Navigator.pop(context);
            });
          },
        );
      },
    );
  }

  void editTask(TodoModel todo, int index) {
    _controller.text = todo.title;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      builder: (context) {
        return TodoBottomSheet(
          title: "Edit Task",
          buttonTitle: "Edit Task",
          controller: _controller,
          onPressed: () {
            TodoModel editedTodo = TodoModel(
              id: todo.id,
              title: _controller.text,
              createdAt: todo.createdAt,
            );

            setState(() {
              db.updateTodo(index, editedTodo);
            });
            _controller.clear();
            Navigator.pop(context);
          },
          onCancel: () {
            setState(() {
              _controller.clear();
              Navigator.pop(context);
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<TodoModel> todos = db.getTodos();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text("ToDo", style: TextStyle(fontWeight: .bold)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              contentPadding: EdgeInsets.all(10),
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
              leading: Checkbox(
                shape: CircleBorder(),
                value: todo.isCompleted,
                onChanged: (value) {
                  setState(() {
                    db.toggleComplete(index);
                  });
                },
              ),
              title: Text(
                todo.title,
                style: TextStyle(
                  decoration: todo.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                ),
              ),
              subtitle: Text(todo.description ?? ""),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      editTask(todo, index);
                    },
                    icon: Icon(Icons.edit),
                  ),
                  IconButton(
                    onPressed: () {
                      todo.delete();
                      setState(() {});
                    },
                    icon: Icon(Icons.delete),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
