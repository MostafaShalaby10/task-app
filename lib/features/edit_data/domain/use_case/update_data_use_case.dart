
import '../../../auth/data/model/auth_request_model.dart';
import '../repos/update_data_repo.dart';

class UpdateDataUseCase {
  
final UpdateDataRepo updateDataRepo;

  UpdateDataUseCase(this.updateDataRepo);
  Future updateUserData(AuthRequestModel requestModel) async {
    return await updateDataRepo.updateUserData(requestModel);
  }
}