import 'package:flutter/material.dart';
import 'package:my_firebase/screens/authenticate/sign_in.dart';
import 'package:my_firebase/services/auth.dart';
import 'package:my_firebase/utils/snackbar.dart';

class SignOut extends StatefulWidget {
  const SignOut({super.key});

  @override
  State<SignOut> createState() => _SignOutState();
}

class _SignOutState extends State<SignOut> {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[100],
      appBar: AppBar(
        backgroundColor: Colors.brown[400],
        elevation: 0.0,
        title: Text('My Firebase Auth App'),
      ),
      body: Container(
          alignment: Alignment.topCenter,
          padding: EdgeInsets.symmetric(vertical: 50.0, horizontal: 50.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Sign Out Anon'),
            onPressed: () async {
              dynamic result = await _authService.signInAnon();
              if (result != null) {
                showSuccessMessage(context, msg: "you're signed out");
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => SignIn()));
              } else {
                showErrorMessage(context, msg: "you're error signing out");
              }
            },
          )),
    );
  }
}
