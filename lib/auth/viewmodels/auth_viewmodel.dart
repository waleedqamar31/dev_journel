import 'package:dev_journel/auth/repositories/auth_repository.dart';
import 'package:dev_journel/core/states/ui_states.dart';
import 'package:dev_journel/user/models/user_model.dart';
import 'package:flutter/material.dart';

class AuthViewmodel extends ChangeNotifier {
  final AuthRepository _repository;
  AuthViewmodel(this._repository);
  UiState<UserModel?> state = Initial<UserModel?>();

  Future<void> login(String email, String password) async {
    state = Loading<UserModel?>();
    notifyListeners();
    try {
      final user = await _repository.login(email: email, password: password);
      state = Success<UserModel?>(user);
    } catch (e) {
      state = Error<UserModel?>(e.toString());
    }
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    state = Loading<UserModel?>();
    notifyListeners();
    try {
      final user = await _repository.register(
        name: name,
        email: email,
        password: password,
      );
      state = Success<UserModel?>(user);
    } catch (e) {
      state = Error<UserModel?>(e.toString());
    }
    notifyListeners();
  }

  Future<void> logout() async {
    state = Loading<UserModel?>();
    notifyListeners();
    try {
      await _repository.logout();
      state = Success<UserModel?>(null);
    } catch (e) {
      state = Error<UserModel?>(e.toString());
    }
    notifyListeners();
  }

  void clearState() {
    state = Initial<UserModel?>();
    notifyListeners();
  }
}
