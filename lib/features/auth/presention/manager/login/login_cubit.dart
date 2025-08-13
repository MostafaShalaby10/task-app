
import 'package:bloc/bloc.dart';
import 'package:chat_app/core/service/firebase_service.dart';
import 'package:chat_app/features/auth/domain/use_case/auth_use_case.dart';
import 'package:meta/meta.dart';

import '../../../../../core/service/shared_prefrences.dart';
import '../../../data/model/auth_request_model.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authUseCase) : super(LoginInitial());
  final AuthUseCase authUseCase;

  login({required String email, required String password}) async {
    emit(LoginLoading());
    final requestModel = AuthRequestModel(email: email, password: password);
    authUseCase
        .login(requestModel)
        .then((value) async {
          // log(FirebaseService().auth.currentUser!.uid);
          await SharedPrefs.saveData(key: "uid", value: FirebaseService().auth.currentUser!.uid);
          emit(LoginSuccess());
        })
        .catchError((error) {
          emit(LoginFailure(error.toString()));
        });
  }
}
