import 'package:equatable/equatable.dart';

abstract class ToDoEvent extends Equatable {
  const ToDoEvent();

  @override
  List<Object?> get props => [];
}

class AddToDOEvent extends ToDoEvent {
  final String task;

  const AddToDOEvent({required this.task});

  @override
  List<Object?> get props => [task];
}

class RemoveToDoState extends ToDoEvent {
  final Object task;

  const RemoveToDoState({required this.task});

  @override
  List<Object?> get props => [task];
}
