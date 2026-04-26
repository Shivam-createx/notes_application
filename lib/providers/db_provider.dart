import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes_application/main.dart';
import 'package:notes_application/utils/my_message.dart';
import 'package:notes_application/utils/note_model.dart';

class DbProvider with ChangeNotifier {
  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;
  List<NoteModel> notes = [];
  bool isloading = false;

  void addNote(String title, String desc) async {
    _isLoading(true);
    try {
      final uid = auth.currentUser!.uid;
      String id = DateTime.now().millisecondsSinceEpoch.toString();
      NoteModel note = NoteModel(id, uid, desc, title, DateTime.now());
      await db.collection('notes').doc(id).set(note.toMap());
      getNote();
      Navigator.pop(navigatorkey.currentContext!);
    } on FirebaseException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void getNote() async {
    _isLoading(true);
    notes.clear();
    try {
      final result = await db
          .collection('notes')
          .where('user_id', isEqualTo: auth.currentUser!.uid)
          .get();
      for (var doc in result.docs) {
        NoteModel note = NoteModel.fromMap(doc.data());
        notes.add(note);
      }
      notifyListeners();
    } on FirebaseException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void updateNote(String title, String desc, String id) async {
    _isLoading(true);
    try {
      await db.collection('notes').doc(id).update({
        'title': title.trim(),
        'desc': desc.trim(),
      });
      getNote();
      Navigator.pop(navigatorkey.currentContext!);
    } on FirebaseException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _isLoading(false);
    }
  }

  void deleteNote(String id) async {
    _isLoading(true);
    try {
      await db.collection('notes').doc(id).delete();
      getNote();
    } on FirebaseException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    }
  }

  void _isLoading(bool value) {
    isloading = value;
    notifyListeners();
  }
}
