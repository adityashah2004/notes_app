import 'package:flutter/material.dart';
import 'package:notes_app/providers/notes_provider.dart';
import 'package:provider/provider.dart';

class AddNotesScreen extends StatefulWidget {
  const AddNotesScreen({super.key});

  @override
  State<AddNotesScreen> createState() => _AddNotesScreenState();
}

class _AddNotesScreenState extends State<AddNotesScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Notes'), centerTitle: true),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            TextFormField(
              controller: title,
              decoration: InputDecoration(
                hintText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return 'Please enter title';
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: desc,
              decoration: InputDecoration(
                hintText: 'Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
              validator: (value){
                if(value == null || value.isEmpty){
                  return 'Please enter description';
                }
                return null;
              },
            ),
            SizedBox(height: 15 + 15),
            Consumer<NotesProvider>(
              builder: (context,provider,child) {
                return provider.loading? Center(child: CircularProgressIndicator(),):
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      provider.addNote(title.text, desc.text);
                    }
                  },
                  child: Text('Save'),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}
