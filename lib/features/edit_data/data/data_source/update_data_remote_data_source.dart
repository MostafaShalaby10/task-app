import 'package:chat_app/features/auth/data/model/auth_request_model.dart';

import '../../../../core/service/firebase_service.dart';

abstract class UpdateDataRemoteDataSource {
  Future updateUserData(AuthRequestModel requestModel);
}

class UpdateDataRemoteDataSourceImpl implements UpdateDataRemoteDataSource {
  final fireStore = FirebaseService().fireStore;
  final auth = FirebaseService().auth;
  @override
  Future updateUserData(AuthRequestModel requestModel) async {
    return await fireStore
        .collection("users")
        .doc(auth.currentUser!.uid)
        .update(requestModel.toJson());
  }
}
