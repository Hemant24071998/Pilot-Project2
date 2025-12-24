// logic for handlig login actions and state management
import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:riverpod/legacy.dart';

// import hive manager
import '../core/hive_manager.dart';

// state notifier and notifier provider for login state management

class LoginViewModel extends StateNotifier<bool> {
  LoginViewModel() : super(false) {
    _checkSaved();
  }
  // to check if remember me is true or false on app start
  void _checkSaved() {
    if (HiveManager.getRememberMe()) {
      // if remember me is true then set the state to true
      state = true;
    }
  }

  Future<void> login(
    String username,
    String email,
    String password,
    bool rememberMe,
  ) async {
    // validation
    if (email.isEmpty || password.isEmpty) {
      return;
    }
    // this is to save user data on login
    // save data using hive manager
    await HiveManager.setUserName(username);
    await HiveManager.setEmail(email);
    await HiveManager.setPassword(password);
    await HiveManager.setRememberMe(rememberMe);
    state = true;
  }

  Future<void> logout() async {
    await HiveManager.clearLogin();
    state = false;
  }
}

final LoginViewModelProvider = StateNotifierProvider<LoginViewModel, bool>((
  ref,
) {
  return LoginViewModel();
});
