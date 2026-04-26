import 'package:flutter/material.dart';
import 'package:notes_application/main.dart';

void showMsg(String? msg, [bool isError = true]) {
  scaffoldMessengerkey.currentState?.showSnackBar(
    SnackBar(
      content: Text(msg ?? ''),
      backgroundColor: isError ? Colors.red : Colors.green,
    ),
  );
}
