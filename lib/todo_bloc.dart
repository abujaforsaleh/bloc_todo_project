// bloc/todo_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:bloc_todo_project/todo.dart';
import 'package:bloc_todo_project/todo_state.dart';
import 'package:uuid/uuid.dart';
part 'todo_event.dart';


class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(const TodoState()) {
    on<TodoLoadEvent>(_onLoad);
    on<TodoAddEvent>(_onAdd);
    on<TodoToggleEvent>(_onToggle);
    on<TodoDeleteEvent>(_onDelete);
  }

  void _onLoad(TodoLoadEvent event, Emitter<TodoState> emit) {
    // Simulate loading
    emit(state.copyWith(isLoading: true));

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      emit(state.copyWith(
        isLoading: false,
        todos: [], // Start with empty list
      ));
    });
  }

  void _onAdd(TodoAddEvent event, Emitter<TodoState> emit) {
    final newTodo = Todo(
      id: const Uuid().v4(),
      title: event.title,
    );

    emit(state.copyWith(
      todos: [...state.todos, newTodo],
    ));
  }

  void _onToggle(TodoToggleEvent event, Emitter<TodoState> emit) {
    final updatedTodos = state.todos.map((todo) {
      return todo.id == event.id
          ? todo.copyWith(completed: !todo.completed)
          : todo;
    }).toList();

    emit(state.copyWith(todos: updatedTodos));
  }

  void _onDelete(TodoDeleteEvent event, Emitter<TodoState> emit) {
    final updatedTodos = state.todos
        .where((todo) => todo.id != event.id)
        .toList();

    emit(state.copyWith(todos: updatedTodos));
  }
}