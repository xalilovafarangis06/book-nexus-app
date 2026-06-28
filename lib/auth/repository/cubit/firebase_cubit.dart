import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:cosmic/auth/repository/cubit/firebase_state.dart';
import 'package:cosmic/auth/repository/repository/auth_service.dart';

class FirebaseCubit extends Cubit<FirebaseState> {
  final AuthService repo;
  FirebaseCubit({required this.repo}) : super(FirebaseInitial());

  Future<void> signUp({required String email, required String password}) async {
    emit(FirebaseLoading());
    try {
      final creds = await repo.signUp(email: email, password: password);
      emit(FirebaseSuccess(user: creds.user!));
    } catch (e) {
      FirebaseError(message: e.toString());
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    emit(FirebaseLoading());
    try {
  
    } catch (e) {
      
    }
  }
}
