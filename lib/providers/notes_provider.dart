import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/utils/show_messages.dart';

import '../models/note_model.dart';

class NotesProvider with ChangeNotifier{

  List<NoteModel> notes = [];
  bool loading = false;
  FirebaseFirestore db = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;

  void addNote(String title, String desc) async{
    _loading(true);
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    try{
      NoteModel note = NoteModel(id,auth.currentUser!.uid,title,desc,DateTime.now());
      await db.collection('notes').doc(id).set(note.toMap());
      Navigator.pop(navigatorKey.currentContext!);
      getNotes();

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }

  }
  void updateNote(NoteModel note) async{

  }
  void deleteNote(NoteModel note) async{
    _loading(true);
    try{
      await db.collection('notes').doc(note.id).delete();
      getNotes();
    
    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }


  }
  void getNotes() async{
    notes.clear();
    _loading(true);
    try{
      final result = await db.collection('notes').get();
      for(var doc in result.docs){
        NoteModel note = NoteModel.fromMap(doc.data());
        notes.add(note);

      }
      notifyListeners();

    }on FirebaseAuthException catch(e){
      showMsg(e.message);
    }
    catch(e){
      showMsg(e.toString());
    }finally{
      _loading(false);
    }

  }

  _loading(bool value){
    loading = value;
    notifyListeners();
  }





}