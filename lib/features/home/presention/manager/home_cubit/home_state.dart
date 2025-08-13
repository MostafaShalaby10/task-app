part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeSuccess extends HomeState {}

final class HomeError extends HomeState {
  final String error;

  HomeError(this.error);
}
final class SuccessGetProfileImageState extends HomeState {}

final class ErrorGetProfileImageState extends HomeState {}

final class LoadingUploadProfileImageState extends HomeState {}

final class SuccessUploadProfileImageState extends HomeState {}

final class ErrorUploadProfileImageState extends HomeState {}


