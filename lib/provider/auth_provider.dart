

import 'package:class_1/db_helper/auth_db_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../utils/share_pref_service/share_pref_service.dart';

class AuthProvider extends ChangeNotifier{

  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isLoading = false;
  String?  _errMsg;

  bool get isLoading => _isLoading;
  String? get errMsg => _errMsg;

  void _setLoading(bool value){
    _isLoading = value;
    notifyListeners();
  }


  Future<bool> loginAdmin(String email, String password) async {
    _setLoading(true);
    _errMsg = null;
    try{
      final userCredential = await _auth.signInWithEmailAndPassword(email: email, password: password);
      if(userCredential.user != null){
        final isAdmin = await AuthDbHelper.checkAdmin(email);
        if(isAdmin){
          await SharePreService.saveToken(userCredential.user!.uid);
          await SharePreService.saveRole('admin');
          _setLoading(false);
          return true;
        } else{
          await _auth.signOut();
          _errMsg = "You are not an Admin";
          _setLoading(false);
          return false;

        }

      }

    } on FirebaseAuthException catch(e){
      _errMsg = e.message;
      _setLoading(false);
      return false;
    } catch(e){
      _errMsg = e.toString();
    }

    _isLoading = false;
    notifyListeners();
    return false;

  }


  Future<void> logoutAdmin() async{
    await SharePreService.clearAuthData();
    await _auth.signOut();
  }





}