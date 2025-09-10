import 'package:flutter_bloc/flutter_bloc.dart';
import 'todoevents.dart';
import 'todostate.dart';

class ToDoBloc extends Bloc<ToDoEvent,ToDoState> {
  ToDoBloc() : super(ToDoState()) {
    on<AddToDo>((event, emit) {
      final newToDo = ToDo(id: event.id, title: event.title);
      final updatedList = List<ToDo>.from(state.toDoList)..add(newToDo);
      emit(ToDoState(toDoList: updatedList));
    });

    on<ToggleToDo>((event, emit) {
      final updatedList = state.toDoList.map((todo) {
        if (todo.id == event.id) {
          return ToDo(id: todo.id, title: todo.title, isDone: !todo.isDone);
        }
        return todo;
      }).toList();
      emit(ToDoState(toDoList: updatedList));
    });

    on<DeleteToDo>((event, emit) {
      final updatedList = state.toDoList.where((todo) => todo.id != event.id).toList();
      emit(ToDoState(toDoList: updatedList));
    });

    on<EditToDo>((event, emit) {
      final updatedList = state.toDoList.map((todo) {
        if (todo.id == event.id) {
          return ToDo(id: todo.id, title: event.newTitle, isDone: todo.isDone);
        }
        return todo;
      }).toList();
      emit(ToDoState(toDoList: updatedList));
    });
  }
}