import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/common/constants/app_strings.dart';
import 'package:todo_cubit/app/common/enum/todo_status.dart';
import 'package:todo_cubit/app/features/data/repositories/auth/auth_repository.dart';
import 'package:todo_cubit/app/features/data/repositories/todo/todo_repository.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final AuthRepository _authRepository;
  final TodoRepository _todoRepository;

  HomeCubit(this._authRepository, this._todoRepository) : super(HomeState());

  Future<void> fetchUserProfile() async {
    emit(state.copyWith(status: HomeStatus.loading));

    final uid = FirebaseAuth.instance.currentUser?.uid;


    if (uid == null) {
      emit(
        state.copyWith(
          status: HomeStatus.error,
          errorMessage: AppStrings.noUserInfo,
        ),
      );
      return;
    }
    final result = await _authRepository.getUserData(uid);
    if (result.success) {
      emit(state.copyWith(status: HomeStatus.success, user: result.data));
    } else {
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: result.message),
      );
    }
  }

  Future<void> addTodo(String title, String subtitle, TodoStatus status) async {
    emit(state.copyWith(status: HomeStatus.loading));
    final createdAt = state.selectedDay;

    final result = await _todoRepository.addTodo(title, subtitle, status,createdAt);
    if (result.success) {
      await onDateSelected(state.selectedDay, state.focusedDay);
      emit(state.copyWith(status: HomeStatus.success));
    } else {
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: result.message),
      );
    }
  }

  void selectStatus(TodoStatus newStatus) {
    emit(state.copyWith(selectedStatus: newStatus));
  }

  Future<void> onDateSelected(DateTime selectedDay, DateTime focusedDay) async {
    emit(
      state.copyWith(
        selectedDay: selectedDay,
        focusedDay: focusedDay,
        status: HomeStatus.loading,
      ),
    );
    final result = await _todoRepository.getTodosByDate(selectedDay);
    if (result.success) {
      emit(state.copyWith(status: HomeStatus.success, todos: result.data));
    } else {
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: result.message),
      );
    }
  }

  void updateIsDone(bool value)async {
    emit(state.copyWith(isDone: value));
    final result = await _todoRepository.updateIsDone(value);
    debugPrint("isDone: ${state.isDone}");
    if(!result.success){
      debugPrint("homecubit: ${result.message}");
    }
  }
}
