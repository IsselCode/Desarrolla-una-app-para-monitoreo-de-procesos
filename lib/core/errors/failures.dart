import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {

  final List<dynamic> properties;

  const Failure([this.properties = const <dynamic>[]]);

  @override
  // TODO: implement props
  List<Object?> get props => properties;

}

// Fallos

class ServerFailure extends Failure {

  String message;

  ServerFailure({
    required this.message,
  });

}