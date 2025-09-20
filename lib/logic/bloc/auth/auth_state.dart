import 'package:equatable/equatable.dart';
import 'package:greenie/data/models/user_model.dart';
import 'package:greenie/data/models/officer_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final UserModel? user;
  final OfficerModel? officer;

  const Authenticated({this.user, this.officer});

  @override
  List<Object?> get props => [user, officer];
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}