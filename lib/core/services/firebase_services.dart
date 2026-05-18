import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pulse_community/model/model_page.dart';

class FirebaseServices {
  Future<void> addAuthDetails(AuthModel model, String uid) async {
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .set(model.toJson());
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> addComment(Commentmodel model) async {
    try {
      await FirebaseFirestore.instance
          .collection("comment")
          .add(model.toJson());
    } catch (e) {
      log(e.toString());
    }
  }
}
