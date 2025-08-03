import 'package:hive/hive.dart';

part 'user.g.dart'; // This must match the filename exactly!

@HiveType(typeId: 1)
class User extends HiveObject {
  @HiveField(0)
  String email;

  @HiveField(1)
  String password;

  User({
    required this.email,
    required this.password,
  });
}
