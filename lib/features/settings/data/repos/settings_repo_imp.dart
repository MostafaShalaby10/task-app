import 'package:chat_app/features/settings/data/data_source/settings_remote_data_source.dart';

import '../../domain/repos/settings_repo.dart';

class SettingsRepoImp implements SettingsRepo{
  SettingsRemoteDataSource settingsRemoteDataSource;
  SettingsRepoImp(this.settingsRemoteDataSource);
  @override
  Future getUserData() async{
  return await settingsRemoteDataSource.getUserData();
  }

  @override
  Future logout() async{
   return await settingsRemoteDataSource.logout();
  }

}