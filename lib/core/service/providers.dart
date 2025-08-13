import 'package:chat_app/core/manager/file_manager_cubit/file_manager_cubit.dart';
import 'package:chat_app/core/service/di.dart';
import 'package:chat_app/features/home/presention/manager/home_cubit/home_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/settings/presention/manager/theme_cubit/theme_cubit.dart';

class Providers {
  Providers._(); 
  static final List<BlocProvider> providers = [
    BlocProvider<ThemeCubit>(create: (context) => getIt<ThemeCubit>()),
    BlocProvider<HomeCubit>(create: (context) => getIt<HomeCubit>()..getAllUsers()),
    BlocProvider<FileManagerCubit>(create: (context) => getIt<FileManagerCubit>()),
    // BlocProvider<SettingsCubit>(create: (context) => getIt<SettingsCubit>()..getUserData()),
  ];
}
