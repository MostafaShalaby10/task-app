part of 'update_data_cubit.dart';

@immutable
sealed class UpdateDataState {}

final class UpdateDataInitial extends UpdateDataState {}

final class LoadingUpdateData extends UpdateDataState {}

final class SuccessUpdateData extends UpdateDataState {}

final class ErrorUpdateData extends UpdateDataState {
  final String error;

  ErrorUpdateData(this.error);
}

