import 'package:dev_journel/user/models/user_model.dart';
import 'package:dev_journel/user/repositories/user_repository.dart';
import 'package:dev_journel/core/states/ui_states.dart';
import 'package:flutter/material.dart';

class UserViewmodel extends ChangeNotifier {
  final UserRepository _repository;
  UserViewmodel(this._repository);

  UserModel? user;

  UiState<UserModel?> state = Initial<UserModel?>();

  Future<void> loadUser(String uid) async {
    state = Loading<UserModel?>();
    notifyListeners();
    try {
      user = await _repository.getUser(uid);

      if (user == null) {
        state = Empty<UserModel?>();
      } else {
        state = Success<UserModel?>(user);
      }
    } catch (e) {
      state = Error<UserModel?>(e.toString());
    }

    notifyListeners();
  }

  Future<void> updateUser(UserModel user, String uid) async {
    await _repository.updateUser(user, uid);

    user = UserModel(
      id: uid,
      name: user.name,
      email: user.email,
      bio: user.bio,
      imgUrl: user.imgUrl,
    );

    notifyListeners();
  }
}
