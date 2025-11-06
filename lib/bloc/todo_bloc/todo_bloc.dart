import 'package:bloc_app_flutter/bloc/todo_bloc/todo_event.dart';
import 'package:bloc_app_flutter/bloc/todo_bloc/todo_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoBloc extends Bloc<ToDoEvent, TodoState> {
  final List<String> todoList = [];
  TodoBloc() : super(const TodoState()) {
    on<AddToDOEvent>(_addToDoEvent);
    on<RemoveToDoState>(_removeToDoEvent);
  }

  void _addToDoEvent(AddToDOEvent event, Emitter<TodoState> emit) {
    todoList.add(event.task);
    emit(state.copyWith(todoList: List.from(todoList)));
  }

  void _removeToDoEvent(RemoveToDoState event, Emitter<TodoState> emit) {
    todoList.remove(event.task);
    emit(state.copyWith(todoList: List.from(todoList)));
  }
}
