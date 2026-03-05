import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../common/constants/app_strings.dart';
import '../cubit/home_cubit.dart';

class TodoCalendar extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime selectedDay;
  const TodoCalendar({
    super.key,
    required this.focusedDay,
    required this.selectedDay,
  });

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      focusedDay: focusedDay,
      firstDay: DateTime.utc(2022, 1, 1),
      locale: AppStrings.calendarLocal,
      lastDay: DateTime.utc(2030, 12, 31),
      selectedDayPredicate: (day) => isSameDay(selectedDay, day),
      onDaySelected: (selectedDay, focusedDay) {
        context.read<HomeCubit>().onDateSelected(selectedDay, focusedDay);
      },
      headerStyle: HeaderStyle(
        titleTextStyle: TextStyle(fontSize: 20),
        formatButtonVisible: false,
        titleCentered: false,
      ),
    );
  }
}
