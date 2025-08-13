import '../../../auth/data/model/auth_request_model.dart';
import '../../domain/repos/update_data_repo.dart';
import '../data_source/update_data_remote_data_source.dart';

class UpdateDataRepoImp implements UpdateDataRepo {
  final UpdateDataRemoteDataSource updateDataRemoteDataSource;

  UpdateDataRepoImp(this.updateDataRemoteDataSource);
  @override
  Future updateUserData(AuthRequestModel requestModel) async {
    return await updateDataRemoteDataSource.updateUserData(requestModel);
  }

}