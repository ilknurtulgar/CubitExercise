import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/settings/cubit/settings_state.dart';

import '../../../data/repositories/auth/auth_repository.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final AuthRepository _authRepository;
  SettingsCubit(this._authRepository) : super(SettingsState());

  void toggleDarkMode(bool value) async {
    emit(state.copyWith(isDarkMode: value));

    final result = await _authRepository.updateDarkMode(value);

    if (!result.success) {
      debugPrint("Theme error");
    }
  }
}
