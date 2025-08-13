import 'package:bloc/bloc.dart';
import 'package:chat_app/features/auth/data/model/auth_request_model.dart';
import 'package:chat_app/features/settings/domain/use_case/settings_use_case.dart';
import 'package:meta/meta.dart';

import '../../../../../core/service/shared_prefrences.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this.settingsUseCase) : super(SettingsInitial());
  SettingsUseCase settingsUseCase;
  AuthRequestModel? user;

  getUserData() async {
    emit(LoadingGetUserData());
    await settingsUseCase
        .getUserData()
        .then((value) {
          user = AuthRequestModel.fromJson(value.data());
          emit(SuccessGetUserData());
        })
        .catchError((error) {
          emit(ErrorGetUserData(error.toString()));
        });
  }

  logout() async {
    emit(LoadingLogout());
    await settingsUseCase
        .logout()
        .then((value)async {
        await  SharedPrefs.removeData(key: "uid");
          emit(SuccessLogout());
        })
        .catchError((error) {
          emit(ErrorLogout(error.toString()));
        });
  }
}
