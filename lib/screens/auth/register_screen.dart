import 'package:flutter/material.dart';
import 'package:notes_app/providers/my_auth_provider.dart';
import 'package:provider/provider.dart';

import '../../utils/route_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            SizedBox(height: 20,),
            Image.asset('assets/images/logo.png',height: 100,),
            SizedBox(height: 30,),
            TextFormField(
              controller: email,
              decoration: InputDecoration(
                hintText: 'Email',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter email';
                }
                return null;
              },
            ),
            SizedBox(height: 15,),
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                hintText: 'Name',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Name';
                }
                return null;
              },
            ),
            SizedBox(height: 15,),
            TextFormField(
              controller: password,
              decoration: InputDecoration(
                hintText: 'Password',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter password';
                }
                return null;
              },
            ),
            SizedBox(height: 15,),
            Consumer<MyAuthProvider>(
              builder: (context,provider,child) {
                return provider.loading? Center(child: CircularProgressIndicator(),):
                ElevatedButton(onPressed: (){
                  if(formKey.currentState!.validate()){
                      provider.register(email.text, name.text, password.text);
                  }

                }, child: Text('Register'));
              }
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account ?"),
                TextButton(onPressed: (){
                  Navigator.pushReplacementNamed(context, RouteHelper.login);

                }, child: Text('Login'))
              ],
            )
          ],
        ),
      ),
    );
  }
}
