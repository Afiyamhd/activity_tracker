import 'package:activity_tracker/features/login/model/login_response.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class LoginViewModel with ChangeNotifier {
  Future<LoginResponse> login(String email, String password) async {
    try {
      final userData = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return LoginResponse(
        success: true,
        message: "Login successful",
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    } catch (e) {
      return LoginResponse(success: false, message: e.toString());
    }
    return LoginResponse(success: false, message: "Unknown error occurred");
  }
}

/*
success - true  
messasge -> 
 */
