import 'package:chat_app/features/edit_data/presention/pages/edit_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_text_widget.dart';
import '../manager/settings_cubit/settings_cubit.dart';

class UserHeaderWidget extends StatelessWidget {
  const UserHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        return state is SuccessGetUserData
            ? Column(
                children: [
                  context.read<SettingsCubit>().user!.image == null
                      ? CircleAvatar(
                          radius: 50.r,
                          // backgroundColor: AppColors.primaryColor,
                          child: const Icon(Icons.person),
                        )
                      : CircleAvatar(
                          radius: 50.r,
                          backgroundImage: NetworkImage(
                            context.read<SettingsCubit>().user!.image!,
                          ),
                        ),
                  SizedBox(height: 10.h),
                  CustomTextWidget(
                    text: context.read<SettingsCubit>().user!.name!,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                  CustomTextWidget(
                    text: context.read<SettingsCubit>().user!.bio!,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => EditProfilePage(
                            user: context.read<SettingsCubit>().user!,
                          ),
                        ),
                      );
                    },
                    child: const CustomTextWidget(
                      text: "Edit",
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : const Center(child: CircularProgressIndicator());
      },
    );
  }
}
/*
ListTile(
                leading: context.read<SettingsCubit>().user!.image == null
                    ? const CircleAvatar(
                        // backgroundColor: AppColors.primaryColor,
                        child: Icon(Icons.person),
                      )
                    : CircleAvatar(
                        backgroundImage: NetworkImage(
                          context.read<SettingsCubit>().user!.image!,
                        ),
                      ),
                title: CustomTextWidget(
                  text: context.read<SettingsCubit>().user!.name!,
                ),
                trailing: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (c) => EditProfilePage(
                          user: context.read<SettingsCubit>().user!,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit),
                ),
              )
*/ 