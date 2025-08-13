import '../repos/home_repo.dart';

class HomeUseCase {
  final HomeRepo homeRepo;

  HomeUseCase(this.homeRepo);

  Future getAllUsers() async {
    return await homeRepo.getAllUsers();
  }

}