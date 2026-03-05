import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


extension BlocX on BuildContext {
  // T tipi bir StateStreamableSource (Cubit/Bloc) bekler
  // S tipi ise o Cubit'in State'idir
  bool isPasswordVisible<T extends StateStreamableSource<S>, S extends dynamic>() {
    return select((T bloc) => (bloc.state as dynamic).isPasswordVisibile as bool);
  }
}