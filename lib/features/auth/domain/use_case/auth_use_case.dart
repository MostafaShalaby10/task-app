import 'package:chat_app/features/auth/domain/repos/auth_repo.dart';

import '../../data/model/auth_request_model.dart';

class AuthUseCase {
  AuthRepo authRepo;
  AuthUseCase(this.authRepo);
  Future login(AuthRequestModel requestModel) async {
    await authRepo.login(requestModel);
  }

  Future signup(AuthRequestModel requestModel) async {
   return await authRepo.signup(requestModel);
  }
  Future createAccount(AuthRequestModel requestModel) async{
    return await authRepo.createAccount(requestModel);
  }
}
