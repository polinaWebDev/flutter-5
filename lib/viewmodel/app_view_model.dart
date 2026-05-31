import 'package:flutter/foundation.dart';

import '../data/profile_storage.dart';
import '../model/user_profile.dart';

// состояние всего приложения, логинка и профиль
class AppViewModel extends ChangeNotifier {
  final ProfileStorage _storage;

  bool _loading = true;
  bool _authorized = false;
  UserProfile _profile = UserProfile.empty();

  AppViewModel(this._storage);

  bool get loading => _loading;
  bool get authorized => _authorized;
  UserProfile get profile => _profile;

  //читаем сохранённое состояние
  Future<void> init() async {
    _authorized = await _storage.loadAuthorized();
    _profile = await _storage.loadProfile();
    _loading = false;
    notifyListeners();
  }

  // email с формы входа сразу кладём в профиль, остальное дозаполнят в редакторе
  Future<void> login(String email) async {
    _authorized = true;
    _profile = _profile.copyWith(email: email);
    await _storage.saveAuthorized(true);
    await _storage.saveProfile(_profile);
    notifyListeners();
  }

  Future<void> saveProfile(UserProfile profile) async {
    _profile = profile;
    await _storage.saveProfile(profile);
    notifyListeners();
  }

  Future<void> logout() async {
    await _storage.clear();
    _authorized = false;
    _profile = UserProfile.empty();
    notifyListeners();
  }
}
