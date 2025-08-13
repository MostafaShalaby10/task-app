
import '../../../../core/service/firebase_service.dart';
import '../model/auth_request_model.dart';

abstract class AuthRemoteDataSource {
  Future login(AuthRequestModel requestModel);
  Future signup(AuthRequestModel requestModel);
  Future createAccount(AuthRequestModel requestModel);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final auth =FirebaseService().auth;
  final fireStore = FirebaseService().fireStore;
  @override
  Future login(AuthRequestModel requestModel) async {
    await auth.signInWithEmailAndPassword(
      email: requestModel.email!,
      password: requestModel.password!,
    );
  }

  @override
  Future signup(AuthRequestModel requestModel) async {
    return await auth.createUserWithEmailAndPassword(
      email: requestModel.email!,
      password: requestModel.password!,
    );
  }

  @override
  Future createAccount(AuthRequestModel requestModel) async {
    return await fireStore
        .collection('users')
        .doc(auth.currentUser!.uid)
        .set(requestModel.toJson());
  }
}
