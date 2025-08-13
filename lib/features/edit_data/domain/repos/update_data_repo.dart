import 'package:chat_app/features/auth/data/model/auth_request_model.dart';

abstract class UpdateDataRepo {
  Future updateUserData(AuthRequestModel requestModel);
}

