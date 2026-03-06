import 'package:flutter/material.dart';
import 'package:notes_app/main.dart';

showMsg(String? msg, [bool isError = true]) {
  scaffoldMessengerKey.currentState!.showSnackBar(SnackBar(
      content: Text(msg?? ''),
      backgroundColor: isError ? Colors.red : Colors.green,
      behavior: SnackBarBehavior.floating
  ));
}
