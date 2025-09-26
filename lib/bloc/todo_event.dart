part of 'todo_bloc.dart'; // ONLY THIS LINE - NO IMPORTS

@immutable
sealed class TodoEvent {}

class TodoLoadEvent extends TodoEvent {}

class TodoAddEvent extends TodoEvent {
  final String title;

  TodoAddEvent(this.title);
}

class TodoToggleEvent extends TodoEvent {
  final String id;

  TodoToggleEvent(this.id);
}

class TodoDeleteEvent extends TodoEvent {
  final String id;

  TodoDeleteEvent(this.id);
}