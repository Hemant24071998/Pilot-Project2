// hive package import
import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

// user data model import
import '../model/user_data.dart';

class HiveManager {
  // Hive box names
  static String sessionBox = 'session';

  // variables
  // to store the theme value defualt.
  static String themeKey = 'darkTheme';

  // initialization of hive
  static Future<void> initHive() async {
    await Hive.initFlutter();
    // to intialize hive box
    await Hive.openBox(sessionBox);
  }

  /* <---  STARTS THEME TOGGLE FUCNTIONS   --->*/
  // getters and setters for session box
  // getters are used to retreive the stored value later stored by setter.
  // here getter is syncronous function so no need to use future. Also getter is never async.
  static bool getdarkTheme() {
    final box = Hive.box(sessionBox);
    // using .get function to get the value stored in hive box
    return box.get(themeKey, defaultValue: false);
  }

  //this aint a setter function its just an method to store the value in hive box.
  //real setters and getter don't use async.
  static Future<void> setDarkTheme(bool isDark) async {
    final box = Hive.box(sessionBox);
    // to get the value from user we use .put funtion and also wheneve we restart the app it will remebr the old value.
    await box.put(themeKey, isDark);
  } // also when the setdarkteme is called in theme notifier this function pushes to change the state of app

  // login form getters and setters

  /* <---  ENDS THEME TOGGLE FUCNTIONS   --->*/

  // for login form
  static String usernameKey = 'username';
  static String emailKey = 'email';
  static String passwordKey = 'password';
  static String rememberMeKey = 'rememberMe';

  // getters and  for login form

  static String getUserName() {
    final box = Hive.box(sessionBox);
    return box.get(usernameKey, defaultValue: '');
  }

  static Future<void> setUserName(String username) async {
    final box = Hive.box(sessionBox);
    await box.put(usernameKey, username);
  }

  static String getEmail() {
    final box = Hive.box(sessionBox);
    return box.get(emailKey, defaultValue: '');
  }

  static Future<void> setEmail(String email) async {
    final box = Hive.box(sessionBox);
    await box.put(emailKey, email);
  }

  static String getPassword() {
    final box = Hive.box(sessionBox);
    return box.get(passwordKey, defaultValue: '');
  }

  static Future<void> setPassword(String password) async {
    final box = Hive.box(sessionBox);
    await box.put(passwordKey, password);
  }

  static bool getRememberMe() {
    final box = Hive.box(sessionBox);
    return box.get(rememberMeKey, defaultValue: false);
  }

  static Future<void> setRememberMe(bool rememberMe) async {
    final box = Hive.box(sessionBox);
    await box.put(rememberMeKey, rememberMe);
    if (!rememberMe) {
      await clearLogin();
    }
  }

  static Future<void> clearLogin() async {
    final box = Hive.box(sessionBox);
    await box.delete(usernameKey);
    await box.delete(emailKey);
    await box.delete(passwordKey);
    await box.delete(rememberMeKey);
  }
}
