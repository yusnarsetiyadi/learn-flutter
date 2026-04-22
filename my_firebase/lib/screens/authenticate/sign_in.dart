import 'package:flutter/material.dart';
import 'package:my_firebase/screens/authenticate/sign_out.dart';
import 'package:my_firebase/services/auth.dart';
import 'package:my_firebase/utils/snackbar.dart';

class SignIn extends StatefulWidget {
  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text('Sign In Anon'),
            onPressed: () async {
              dynamic result = await _authService.signInAnon();
              if (result != null) {
                showSuccessMessage(context, msg: "you're signed in");
                print(result.toString());
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => SignOut()));
              } else {
                showErrorMessage(context, msg: "you're error signing in");
              }
            },
          )),
    );
  }
}
