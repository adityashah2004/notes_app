import 'dart:math';

import 'package:flutter/material.dart';
import 'package:notes_app/screens/auth/forgot_password_screen.dart';
import 'package:notes_app/screens/auth/login_screen.dart';

import '../screens/add_note/add_note.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/update_note/update_note.dart';

class RouteHelper {
  static String initial = '/';
  static String login = '/login';
  static String register = '/register';
  static String forgotPassword = '/forgotPassword';
  static String home = '/home';
  static String newNote = '/newNote';
  static const String editNote = '/editNote';

  static routes()=>{
    initial: (context) => SplashScreen(),
    login: (context) => LoginScreen(),
    register: (context) => RegisterScreen(),
    forgotPassword: (context) => ForgotPasswordScreen(),
    home: (context) => HomeScreen(),
    newNote: (context) => AddNotesScreen(),
    // editNote: (context) => UpdateNoteScreen(),

  };

  static onGenerateRoute(RouteSettings settings){

    switch(settings.name){
      case editNote: {
        final args = settings.arguments;
        return MaterialPageRoute(builder: (context)=>UpdateNoteScreen()
        );
      }
    }


  }
}