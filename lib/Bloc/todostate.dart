class ToDo{
  final int id;
  String title;
  bool isDone;
  ToDo({required this.id, required this.title, this.isDone = false});
}

class ToDoState{
  final List<ToDo> toDoList;
  ToDoState({this.toDoList = const []});
}