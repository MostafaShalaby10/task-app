part of 'settings_cubit.dart';

@immutable
sealed class SettingsState {}

final class SettingsInitial extends SettingsState {}

final class LoadingGetUserData extends SettingsState {}

final class SuccessGetUserData extends SettingsState {}

final class ErrorGetUserData extends SettingsState {
  final String error;
  ErrorGetUserData(this.error);
}

final class LoadingLogout extends SettingsState {}

final class SuccessLogout extends SettingsState {}

final class ErrorLogout extends SettingsState {
  final String error; 
  ErrorLogout(this.error);
}
