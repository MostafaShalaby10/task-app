
import 'package:bloc/bloc.dart';
import 'package:chat_app/core/service/firebase_service.dart';
import 'package:chat_app/features/auth/data/model/auth_request_model.dart';
import 'package:chat_app/features/home/domain/use_case/home_use_case.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.homeUseCase) : super(HomeInitial());
  HomeUseCase homeUseCase;
  List<AuthRequestModel> users = [];
  getAllUsers() async {
    users.clear();
    emit(HomeLoading());
    await homeUseCase
        .getAllUsers()
        .then((value) {
          for (var element in value.docs) {
            if (FirebaseService().auth.currentUser!.uid !=
                element.id.toString()) {
              users.add(AuthRequestModel.fromJson(element.data()));
            }
          }
          emit(HomeSuccess());
        })
        .catchError((error) {
          emit(HomeError(error.toString()));
        });
  }

  /*
*/
  
   
}
