import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:light_usage_to_cubit/lamp/cubit/lamp_state.dart';

class LampCubit extends Cubit<LampState> {
  LampCubit() : super(const LampState(isOn: false));

  void toggleLight() {
    //state değerini günceller
    emit(LampState(isOn: !state.isOn));
  }
}
