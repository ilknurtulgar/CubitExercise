
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/app/features/data/models/todo_model.dart';

import '../../../../common/enum/todo_status.dart';
import '../../../data/models/user_model.dart';

enum HomeStatus { initial, loading, success, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final UserModel? user;
  final List<TodoModel> todos;
  final String? errorMessage;
  final TodoStatus selectedStatus;
  final DateTime selectedDay;
  final DateTime focusedDay;
  final bool isDone;

   HomeState({
    this.status = HomeStatus.initial,
    this.errorMessage = '',
    this.user,
    this.todos = const [],
    this.isDone = false,
    this.selectedStatus = TodoStatus.canWait,
    DateTime? selectedDay,
    DateTime? focusedDay
  }) : selectedDay = selectedDay ?? DateTime.now(), focusedDay = focusedDay ?? DateTime.now();

  HomeState copyWith({
    HomeStatus? status,
    UserModel? user,
    String? errorMessage,
    TodoStatus? selectedStatus,
    List<TodoModel>? todos,
    DateTime? selectedDay,
    DateTime? focusedDay,
    bool? isDone,

  }) {
    return HomeState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
      todos: todos ?? this.todos,
      selectedStatus: selectedStatus ?? this.selectedStatus,
      selectedDay: selectedDay ?? this.selectedDay,
      focusedDay: focusedDay ?? this.focusedDay,
      isDone: isDone ?? this.isDone
    );
  }

  @override
  List<Object?> get props => [
    status,
    user,
    errorMessage,
    todos,
    selectedStatus,
    selectedDay,
    focusedDay,
    isDone
  ];
}
