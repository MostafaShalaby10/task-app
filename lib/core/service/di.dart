import 'package:get_it/get_it.dart';

import '../../features/auth/data/data_source/auth_remote_data_source.dart';
import '../../features/auth/data/repos/auth_repo_imp.dart';
import '../../features/auth/domain/repos/auth_repo.dart';
import '../../features/auth/domain/use_case/auth_use_case.dart';
import '../../features/auth/presention/manager/login/login_cubit.dart';
import '../../features/auth/presention/manager/signup/signup_cubit.dart';
import '../../features/edit_data/data/data_source/update_data_remote_data_source.dart';
import '../../features/edit_data/data/repos/update_data_repo_imp.dart';
import '../../features/edit_data/domain/repos/update_data_repo.dart';
import '../../features/edit_data/domain/use_case/update_data_use_case.dart';
import '../../features/edit_data/presention/manager/update_data_cubit/update_data_cubit.dart';
import '../../features/home/data/data_source/home_remote_data_source.dart';
import '../../features/home/data/repos/home_repo_imp.dart';
import '../../features/home/domain/repos/home_repo.dart';
import '../../features/home/domain/use_case/home_use_case.dart';
import '../../features/home/presention/manager/home_cubit/home_cubit.dart';
import '../../features/settings/data/data_source/settings_remote_data_source.dart';
import '../../features/settings/data/repos/settings_repo_imp.dart';
import '../../features/settings/domain/repos/settings_repo.dart';
import '../../features/settings/domain/use_case/settings_use_case.dart';
import '../../features/settings/presention/manager/settings_cubit/settings_cubit.dart';
import '../../features/settings/presention/manager/theme_cubit/theme_cubit.dart';
import '../manager/file_manager_cubit/file_manager_cubit.dart';

final getIt = GetIt.instance;
void setupServiceLocator() {
  registerAuth();
  registerHome();
  registerSettings();
  registerUpdateData();
}

registerAuth() {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepoImp(getIt()));
  getIt.registerLazySingleton<AuthUseCase>(() => AuthUseCase(getIt()));
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));
  getIt.registerFactory<SignupCubit>(() => SignupCubit(getIt()));
  getIt.registerFactory<FileManagerCubit>(() => FileManagerCubit());
}

registerHome() {
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(),
  );
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepoImp(getIt()));
  getIt.registerLazySingleton<HomeUseCase>(() => HomeUseCase(getIt()));
  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt()));
}

registerSettings() {
  getIt.registerLazySingleton<SettingsRemoteDataSource>(
    () => SettingsRemoteDataSourceImpl(),
  );
  getIt.registerLazySingleton<SettingsRepo>(() => SettingsRepoImp(getIt()));
  getIt.registerLazySingleton<SettingsUseCase>(() => SettingsUseCase(getIt()));
  getIt.registerFactory<SettingsCubit>(() => SettingsCubit(getIt()));
  getIt.registerFactory<ThemeCubit>(() => ThemeCubit());
}

registerUpdateData() {
  getIt.registerLazySingleton<UpdateDataRemoteDataSource>(
    () => UpdateDataRemoteDataSourceImpl(),
  );
  getIt.registerLazySingleton<UpdateDataRepo>(() => UpdateDataRepoImp(getIt()));
  getIt.registerLazySingleton<UpdateDataUseCase>(
    () => UpdateDataUseCase(getIt()),
  );
  getIt.registerFactory<UpdateDataCubit>(() => UpdateDataCubit(getIt()));
}
