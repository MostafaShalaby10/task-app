import '../../domain/repos/home_repo.dart';
import '../data_source/home_remote_data_source.dart';

class HomeRepoImp implements HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepoImp(this.homeRemoteDataSource);
  @override
  Future getAllUsers() async{
   return await homeRemoteDataSource.getAllUsers();
  }

}