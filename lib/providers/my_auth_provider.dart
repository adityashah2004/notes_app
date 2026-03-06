import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/route_helper.dart';
import '../utils/show_messages.dart';

class MyAuthProvider with ChangeNotifier {

  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;
  bool loading = false;

  MyAuthProvider(){
    nextScreen();
  }

  void nextScreen() async{
    await Future.delayed(Duration(seconds: 3));
    if(auth.currentUser == null){
      Navigator.pushReplacementNamed(navigatorKey.currentContext!, RouteHelper.login);
    }else{
      Navigator.pushReplacementNamed(navigatorKey.currentContext!, RouteHelper.home);
    }
  }

  void login(String email, String password) async {



    _loading(true);
    try{
      await auth.signInWithEmailAndPassword(email: email, password: password);
      Navigator.pushNamedAndRemoveUntil(
          navigatorKey.currentContext!,
          RouteHelper.home,
              (value)=>false
    );

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }
  }

  void register(String email, String name, String password) async {
    _loading(true);
    try{
      final result = await auth.createUserWithEmailAndPassword(email: email.trim(), password: password.trim());
      userModel user = userModel(
          result.user!.uid,
          name,
          email,
          DateTime.now()
      );
      db.collection('users').doc(result.user!.uid).set(user.toMap());
      Navigator.pushNamedAndRemoveUntil(
          navigatorKey.currentContext!,
          RouteHelper.home,
          (value)=>false
      );

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }

  }

  void forgotPassword(String email) async {
    _loading(true);
    try{

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }

  }

  void logout() async {
    try{

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }

  }

  _loading(bool value){
    loading = value;
    notifyListeners();
  }
}
