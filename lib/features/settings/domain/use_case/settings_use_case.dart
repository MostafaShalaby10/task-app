import 'package:chat_app/features/settings/domain/repos/settings_repo.dart';

class SettingsUseCase {
  SettingsRepo settingsRepo;
  SettingsUseCase(this.settingsRepo);
  Future logout() async {
    return await settingsRepo.logout();
  }

  Future getUserData() async {
    return await settingsRepo.getUserData();
  }
}
