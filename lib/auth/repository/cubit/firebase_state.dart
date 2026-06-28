import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class FirebaseState extends Equatable {
  const FirebaseState();
  @override
  List<Object?> get props => [];
}

class FirebaseInitial extends FirebaseState {}

class FirebaseLoading extends FirebaseState {}

class FirebaseSuccess extends FirebaseState {
  final User user;

  const FirebaseSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class FirebaseError extends FirebaseState {
  final String message;

  const FirebaseError({required this.message});

  @override
  List<Object?> get props => [message];
}
