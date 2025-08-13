import 'package:chat_app/core/service/shared_prefrences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/custom_text_widget.dart';
import '../manager/theme_cubit/theme_cubit.dart';

class ToggleThemeWidget extends StatelessWidget {
  const ToggleThemeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return ListTile(
          title: const CustomTextWidget(text: 'Change Theme'),
          trailing: CustomTextWidget(text: SharedPrefs.getData(key: "theme") == "dark" ? 'Dark' : 'Light'),
          onTap: () {
            context.read<ThemeCubit>().toggleTheme();
            // getIt<ThemeCubit>().toggleTheme();
          },
        );
      },
    );
  }
}
