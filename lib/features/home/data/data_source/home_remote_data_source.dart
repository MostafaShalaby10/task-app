import 'package:chat_app/core/service/firebase_service.dart';

abstract class HomeRemoteDataSource {
  Future getAllUsers();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final fireStore = FirebaseService().fireStore;
  @override
  Future getAllUsers() async{
   return await fireStore.collection('users').get();
  }

}
