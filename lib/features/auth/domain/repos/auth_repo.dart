import 'package:chat_app/features/auth/data/model/auth_request_model.dart';

abstract class AuthRepo {
  Future login(AuthRequestModel requestModel);
  Future signup(AuthRequestModel requestModel);
  Future createAccount(AuthRequestModel requestModel);
}

