import 'package:flutter/material.dart';
import 'package:msc_1/values/todos.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  
  final List<ToDoItem> _todos = [
    ToDoItem(title: 'Complete to-do'),
    ToDoItem(title: 'Another To-Do'),
    ToDoItem(title: 'Third To-Do'),
  ];
  
  void _addToDoItem() async {
    final newToDoTitle =  await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const AddToDoScreen()),
    );
    if (newToDoTitle != null && newToDoTitle.trim().isNotEmpty) {
      setState(() {
        _todos.add(ToDoItem(title: newToDoTitle));
      });
    }
  } 

  // mark the task as done or not done

  void _toggleToDoItem(int index) {
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;
    });
  }

  void _deleteToDoItem(int index) {
    setState(() {
      _todos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text("To-Do App"),
      ),
      body: _todos.isEmpty ? const Center(child: Text("List is empty", style: TextStyle(fontSize: 18, color: Colors.orange),)
      ) : ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (context, index) {
          final todo = _todos[index];
          return Dismissible(
            key: Key(todo.title + index.toString()),
            onDismissed: (direction) {
              _deleteToDoItem(index);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("ToDo Item deleted"))
              );
            },
            background: Container(
              color: Colors.amberAccent,
            ),
            child: Card(
              child: ListTile(
                leading: Checkbox(
                  value: todo.isDone,
                  onChanged: (bool? value) {
                    _toggleToDoItem(index);
                  }
                ),
                title: Text(todo.title),
              ),
            ),
          );
        },
      ),
    ); 

  }
}