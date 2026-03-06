import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app/utils/route_helper.dart';
import 'package:provider/provider.dart';

import '../../providers/notes_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<NotesProvider>(context,listen: false).getNotes();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Notes'),
        centerTitle: true,
      ),
      body: Consumer<NotesProvider>(
        builder: (context, provider, child) {
          return provider.loading ? Center(child: CircularProgressIndicator(),) :
          ListView(
            children: [
              for(var note in provider.notes)
                ListTile(
                  title: Text(note.title,style: Theme.of(context).textTheme.headlineSmall,),
                  subtitle: Text(note.desc),
                  leading: Icon(CupertinoIcons.book),
                  trailing: IconButton(
                      onPressed: (){
                        provider.deleteNote(note);
                      }, icon: Icon(Icons.delete)),
                )
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.pushNamed(context, RouteHelper.newNote);
        
      },child: Icon(Icons.add),),
    );
  }
}
