import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:light_usage_to_cubit/lamp/cubit/lamp_cubit.dart';

import '../widgets/lamp_builder.dart';

class LampView extends StatefulWidget {
  const LampView({super.key});

  @override
  State<LampView> createState() => _LampViewState();
}

class _LampViewState extends State<LampView> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LampCubit(),
      child: LampBuilder(),
    );
  }
}
