import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {

  String uid;
  String name;
  String email;

  UserEntity({
    required this.uid,
    required this.name,
    required this.email,
  });

  @override
  List<Object?> get props => [uid, name, email];

}