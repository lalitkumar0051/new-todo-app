import 'package:hive/hive.dart';
import 'package:hive_setup_tut/model/todo_model.dart';

class TodoDatabase {
  final todoBox = Hive.box<TodoModel>('todoBox');

  // create
  void addTodo(TodoModel todo) {
    todoBox.add(todo);
  }

  // read
  List<TodoModel> getTodos() {
    return todoBox.values.toList();
  }

  // update a todo
  void updateTodo(int index, TodoModel newTodo) {
    todoBox.putAt(index, newTodo);
  }

  //delete
  void deleteTodo(int index) {
    todoBox.deleteAt(index);
  }

  // TOGGLE COMPLETE STATUS
  void toggleComplete(int index) {
    final todo = todoBox.getAt(index);
    if (todo != null) {
      todo.isCompleted = !todo.isCompleted;
      todo.save();
    }
  }
}
