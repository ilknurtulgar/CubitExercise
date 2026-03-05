import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:todo_cubit/app/features/data/datasources/todo_datasource.dart';
import 'package:todo_cubit/app/features/data/repositories/auth/auth_repository_impl.dart';
import 'package:todo_cubit/app/features/data/repositories/todo/todo_repository.dart';
import 'package:todo_cubit/app/features/data/repositories/todo/todo_repository_impl.dart';

import '../../../firebase_options.dart';
import '../../features/data/datasources/auth_datasource.dart';
import '../../features/data/repositories/auth/auth_repository.dart';

class AppFunctions {
  AppFunctions._();
  static final AppFunctions instance = AppFunctions._();
  late final AuthRepository authRepository;
  late final TodoRepository todoRepository;

  Future<void> setUp() async {
    WidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting('tr_TR');
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final authDataSource = AuthDatasource();
    authRepository = AuthRepositoryImpl(authDataSource);
    final todoDatasource = TodoDatasource();
    todoRepository = TodoRepositoryImpl(todoDatasource);
  }
}
