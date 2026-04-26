import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes_application/main.dart';
import 'package:notes_application/utils/my_message.dart';
import 'package:notes_application/utils/route_helper.dart';
import 'package:notes_application/utils/user_model.dart';

class MyAuthProvider with ChangeNotifier {
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db = FirebaseFirestore.instance;
  bool loading = false;
  bool isSuccess = false;

  MyAuthProvider() {
    nextScreen();
  }

  Future<void> nextScreen() async {
    await Future.delayed(Duration(seconds: 3));
    if (auth.currentUser == null) {
      Navigator.pushReplacementNamed(
        navigatorkey.currentContext!,
        RouteHelper.login,
      );
    } else {
      Navigator.pushReplacementNamed(
        navigatorkey.currentContext!,
        RouteHelper.home,
      );
    }
  }

  void login(String email, String password) async {
    _isLoading(true);
    try {
      await auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      Navigator.pushNamedAndRemoveUntil(
        navigatorkey.currentContext!,
        RouteHelper.home,
        (value) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void register(String name, String email, String password) async {
    _isLoading(true);
    try {
      final result = await auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      String uid = result.user!.uid;
      UserModel model = UserModel(uid, name, email, DateTime.now());
      await db.collection('Users').doc(uid).set(model.toMap());
      Navigator.pushNamedAndRemoveUntil(
        navigatorkey.currentContext!,
        RouteHelper.home,
        (value) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void forgotpassword(String email) async {
    _isLoading(true);
    try {
      await auth.sendPasswordResetEmail(email: email.trim());
      showMsg(
        'To reset password a link is sent to your Registered mail',
        false,
      );
      isSuccess = true;
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void logout() async {
    try {
      await auth.signOut();
      Navigator.pushNamedAndRemoveUntil(
        navigatorkey.currentContext!,
        RouteHelper.login,
        (vlaue) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    }
  }

  void _isLoading(bool value) {
    loading = value;
    notifyListeners();
  }
}
