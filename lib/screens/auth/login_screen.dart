import 'package:flutter/material.dart';
import 'package:notes_app/providers/my_auth_provider.dart';
import 'package:notes_app/utils/route_helper.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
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
                    provider.login(email.text, password.text);
                  }

                }, child: Text('Login'));
              }
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: (){
                  Navigator.pushNamed(context, RouteHelper.forgotPassword);

                }, child: Text('Forgot Password?')),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account"),
                TextButton(onPressed: (){
                  Navigator.pushNamed(context, RouteHelper.register);

                }, child: Text('Register!'))
              ],
            )
          ],
        ),
      ),
    );
  }
}
