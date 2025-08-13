import '../../../../core/service/firebase_service.dart';

abstract class SettingsRemoteDataSource {
  Future logout();
  Future getUserData();
}

class SettingsRemoteDataSourceImpl implements SettingsRemoteDataSource {
  final auth = FirebaseService().auth;
  final fireStore = FirebaseService().fireStore;
  @override
  Future logout() async {
    return await auth.signOut();
  }

  @override
  Future getUserData() async {
    return await fireStore
        .collection('users')
        .doc(auth.currentUser!.uid)
        .get();
  }

}
