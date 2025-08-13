part of 'file_manager_cubit.dart';

@immutable
sealed class FileManagerState {}

final class FileManagerInitial extends FileManagerState {}

final class SuccessGetProfileImageState extends FileManagerState {}

final class ErrorGetProfileImageState extends FileManagerState {}

final class LoadingUploadProfileImageState extends FileManagerState {}

final class SuccessUploadProfileImageState extends FileManagerState {}

final class ErrorUploadProfileImageState extends FileManagerState {}

