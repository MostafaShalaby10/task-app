import 'package:chat_app/core/service/di.dart';
import 'package:chat_app/core/widgets/custom_text_widget.dart';
import 'package:chat_app/features/settings/presention/manager/settings_cubit/settings_cubit.dart';
import 'package:chat_app/features/settings/presention/widgets/logout_widget.dart';
import 'package:chat_app/features/settings/presention/widgets/toggle_theme_widget.dart';
import 'package:chat_app/features/settings/presention/widgets/user_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => getIt<SettingsCubit>()..getUserData(),
      child: Scaffold(
        appBar: AppBar(
          title: const CustomTextWidget(text: 'Settings'),
          centerTitle: true,
        ),
        body: const Column(
          children: [UserHeaderWidget(), ToggleThemeWidget(), LogoutWidget()],
        ),
      ),
    );
  }
}
