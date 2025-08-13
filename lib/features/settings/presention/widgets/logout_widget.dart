import 'package:chat_app/features/auth/presention/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/widgets/custom_text_widget.dart';
import '../manager/settings_cubit/settings_cubit.dart';

class LogoutWidget extends StatelessWidget {
  const LogoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsCubit, SettingsState>(
      listener: (context, state) {
        if (state is SuccessLogout) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (c) => const LoginPage()),
            (route) => false,
          );
        }
        if (state is ErrorLogout) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: CustomTextWidget(text: state.error)),
          );
        }
      },
      builder: (context, state) {
        return ListTile(
          leading:  Icon(Icons.logout, color: AppColors().errorColor),
          title:  CustomTextWidget(
            text: 'LogOut',
            color: AppColors().errorColor,
          ),
          onTap: () {
            context.read<SettingsCubit>().logout();
          },
        );
      },
    );
  }
}
