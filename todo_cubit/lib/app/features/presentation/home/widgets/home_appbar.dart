import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/app/features/presentation/settings/views/settings_view.dart';

import '../../../../../core/widgets/responsive_gap.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/app_strings.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: state.user?.profileImage != null
                        ? NetworkImage(state.user!.profileImage!)
                        : null,
                    child: state.user?.profileImage == null
                        ? Icon(Icons.person)
                        : null,
                  ),
                  ResponsiveGap(8),
                  Text(state.user?.username ?? AppStrings.loading),
                ],
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SettingsView()),
                  );
                  debugPrint("settings icon click");
                },
                icon: Icon(Icons.settings, color: AppColors.purple),
              ),
            ],
          );
        },
      ),
    );
  }
}
