import 'package:hive_ce/hive.dart';

part 'user_data.g.dart';

@HiveType(typeId: 0)
class User extends HiveObject {
  @HiveField(0)
  final String username;
  @HiveField(1)
  final String email;
  @HiveField(2)
  final String password;
  @HiveField(3)
  final int rememberMe;

  User({
    required this.username,
    required this.email,
    required this.password,
    required this.rememberMe,
  });

  // to provide data in string format but nice meanning full format.
  String toString() {
    return 'User{username: $username, email: $email, password: [hidden], rememberMe: $rememberMe}';
  }
}
