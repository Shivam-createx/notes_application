import 'package:flutter/material.dart';
import 'package:notes_application/auth/forget_password_screen.dart';
import 'package:notes_application/screens/add_note_screen.dart';
import 'package:notes_application/screens/home.dart';
import 'package:notes_application/auth/login_screen.dart';
import 'package:notes_application/auth/register_screen.dart';
import 'package:notes_application/screens/splash_screen.dart';
import 'package:notes_application/screens/update_note.dart';
import 'package:notes_application/utils/note_model.dart';

class RouteHelper {
  static String initial = '/';
  static String home = '/home';
  static String login = '/loginScreen';
  static String register = '/registerScreen';
  static String forgotpass = '/forgotpassword';
  static String splashScreen = '/splashScreen';
  static String addNote = '/addNote';
  static const String updateNote = '/updateNote';

  static Map<String, WidgetBuilder> route() => {
    initial: (context) => SplashScreen(),
    home: (context) => Home(),
    login: (context) => LoginScreen(),
    register: (context) => RegisterScreen(),
    forgotpass: (context) => ForgetPasswordScreen(),
    addNote: (context) => AddNoteScreen(),
  };

  static onGeneratesRoutes(RouteSettings settings) {
    switch (settings.name) {
      case updateNote:
        {
          NoteModel note = settings.arguments as NoteModel;
          return MaterialPageRoute(
            builder: (context) => UpdateNote(note: note),
          );
        }
    }
  }
}
