import 'package:chat_app/core/widgets/custom_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../settings/presention/pages/settings_page.dart';
import '../manager/home_cubit/home_cubit.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (c) => const SettingsPage()),
                  );
                },
                icon: const Icon(Icons.settings),
              ),
            ],
          ),
          body: state is HomeSuccess
              ? context.read<HomeCubit>().users.isEmpty
                    ? RefreshIndicator(
                        onRefresh: () =>
                            context.read<HomeCubit>().getAllUsers(),

                        child: const Center(
                          child: CustomTextWidget(text: "There is No users"),
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: () =>
                            context.read<HomeCubit>().getAllUsers(),
                        child: ListView.builder(
                          itemCount: context.read<HomeCubit>().users.length,
                          itemBuilder: (context, index) => ListTile(
                            title: CustomTextWidget(
                              text: context
                                  .read<HomeCubit>()
                                  .users[index]
                                  .name
                                  .toString(),
                            ),
                            subtitle: CustomTextWidget(
                              text: context
                                  .read<HomeCubit>()
                                  .users[index]
                                  .bio
                                  .toString(),
                            ),
                            leading:
                                context.read<HomeCubit>().users[index].image ==
                                    null
                                ? const CircleAvatar(
                                    // backgroundColor: AppColors.primaryColor,
                                    child: Icon(Icons.person),
                                  )
                                : CircleAvatar(
                                    backgroundImage: NetworkImage(
                                      context
                                          .read<HomeCubit>()
                                          .users[index]
                                          .image!,
                                    ),
                                  ),
                          ),
                        ),
                      )
              : const Center(
                  child: CircularProgressIndicator(
                    // color: AppColors().primaryColor,
                  ),
                ),
        );
      },
    );
  }
}
