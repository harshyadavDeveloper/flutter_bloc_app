import 'package:bloc_app_flutter/bloc/todo_bloc/todo_bloc.dart';
import 'package:bloc_app_flutter/bloc/todo_bloc/todo_event.dart';
import 'package:bloc_app_flutter/bloc/todo_bloc/todo_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo list bloc'),
      ),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state.todoList.isEmpty) {
            return const Center(
              child: Text('No to list to show'),
            );
          }
          return ListView.builder(
            itemCount: state.todoList.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(
                  state.todoList[index],
                ),
                trailing: IconButton(
                    onPressed: () {
                      context
                          .read<TodoBloc>()
                          .add(RemoveToDoState(task: state.todoList[index]));
                    },
                    icon: const Icon(Icons.delete)),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          for (int i = 0; i < 5; i++) {
            context
                .read<TodoBloc>()
                .add(AddToDOEvent(task: 'Task ${i.toString()}'));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
