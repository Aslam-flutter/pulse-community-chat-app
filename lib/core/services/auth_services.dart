import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:pulse_community/model/model_page.dart';

class AuthServices {
  // Future<UserCredential?> registerUser(String email, String password) async {
  //   try {
  //     final credential = await FirebaseAuth.instance
  //         .createUserWithEmailAndPassword(email: email, password: password);
  //     return credential;
  //   } catch (e) {
  //     log(e.toString());
  //   }
  //   return null;
  // }
  Future<UserCredential?> registerUser(AuthModel model) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: model.email.toString(),
            password: model.password.toString(),
          );
      return credential;
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  Future<UserCredential?> loginUser(AuthModel model) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: model.email.toString(),
        password: model.password.toString(),
      );
      return credential;
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
