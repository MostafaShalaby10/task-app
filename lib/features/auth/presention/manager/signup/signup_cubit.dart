import 'dart:developer';

import 'package:chat_app/core/manager/file_manager_cubit/file_manager_cubit.dart';
import 'package:chat_app/core/service/shared_prefrences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/model/auth_request_model.dart';
import '../../../domain/use_case/auth_use_case.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.authUseCase) : super(SignupInitial());
  final AuthUseCase authUseCase;
  signup(context, {required AuthRequestModel requestModel}) async {
    emit(SignupLoading());
    try {
      final value = await authUseCase.signup(requestModel);
      log(value.user!.uid);

      await BlocProvider.of<FileManagerCubit>(context).uploadProfileImage();
      final imageUrl = BlocProvider.of<FileManagerCubit>(context).profileURL;

      final updatedRequestModel = requestModel.copyWith(
        id: value.user!.uid,
        image: imageUrl,
      );

      await authUseCase.createAccount(updatedRequestModel);
      await SharedPrefs.saveData(key: "uid", value: value.user!.uid);
      emit(SignupSuccess());
    } catch (error) {
      emit(SignupFailure(error.toString()));
    }
  }
}
