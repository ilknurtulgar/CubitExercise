import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/lamp_cubit.dart';
import '../cubit/lamp_state.dart';

class LampBuilder extends StatelessWidget {
  const LampBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LampCubit, LampState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: state.isOn ? Colors.red : Colors.green,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<LampCubit>().toggleLight();
                  },
                  child: Text("Change", style: TextStyle(color: Colors.amber)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
