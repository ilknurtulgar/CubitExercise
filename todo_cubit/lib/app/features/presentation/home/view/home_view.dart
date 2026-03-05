
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/home/widgets/home_appbar.dart';
import 'package:todo_cubit/core/widgets/responsive_gap.dart';

import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/add_floating_action_button.dart';
import '../widgets/todo_calendar.dart';
import '../widgets/todo_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchUserProfile();
    context.read<HomeCubit>().onDateSelected(DateTime.now(), DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {},
        buildWhen: (previous, current) => previous.status != current.status || 
        previous.selectedDay != current.selectedDay || previous.todos != current.todos ||
    previous.focusedDay != current.focusedDay || previous.todos != current.todos,
        listenWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  TodoCalendar(focusedDay: state.focusedDay, selectedDay: state.selectedDay),
                  ResponsiveGap(15),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 10, bottom: 20),
                      itemCount: state.todos.length,
                      itemBuilder: (BuildContext context, int index) { 
                        final todo = state.todos[index];
                      return TodoCard(todo: todo);
                     },
                    ),
                  ),
                  //deleteTodo
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: AddFloatingActionButton(),
    );
  }
}


