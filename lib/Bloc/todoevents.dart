abstract class ToDoEvent{}
class AddToDo extends ToDoEvent{
  final String title;
  int id;
  AddToDo({required this.title, required this.id});
}
class ToggleToDo extends ToDoEvent{
  final int id;
  ToggleToDo({required this.id});
}
class DeleteToDo extends ToDoEvent{
  final int id;
  DeleteToDo({required this.id});
}
class EditToDo extends ToDoEvent{
  final int id;
  final String newTitle;
  EditToDo({required this.id, required this.newTitle});
}