import 'package:chat_app/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:chat_app/features/auth/domain/repos/auth_repo.dart';

import '../model/auth_request_model.dart';

class AuthRepoImp implements AuthRepo{
  AuthRemoteDataSource authRemoteDataSource;
  AuthRepoImp(this.authRemoteDataSource);
  @override
  Future login(AuthRequestModel requestModel)async {
   await authRemoteDataSource.login(requestModel);
  }

  @override
  Future signup(AuthRequestModel requestModel) async{
   return await authRemoteDataSource.signup(requestModel);
  }
  @override
  Future createAccount(AuthRequestModel requestModel) async{
   return await authRemoteDataSource.createAccount(requestModel);
  }
}
