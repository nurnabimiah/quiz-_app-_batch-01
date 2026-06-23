import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../db_helper/student_db_helper.dart';
import '../model/student_model.dart';
import '../utils/share_pref_service/share_pref_service.dart';

class StudentSignUpProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> signUpStudent(StudentModel student) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: student.email,
        password: student.password,
      );

      if (credential.user != null) {
        student.uid = credential.user!.uid;
        await StudentDbHelper.addNewStudents(student);
        
        // Save the uid as token and set role
        await SharePreService.saveToken(credential.user!.uid);
        await SharePreService.saveRole('student');
        
        _setLoading(false);
        return true;
      }
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? "Sign up failed";
    } catch (e) {
      _errorMessage = "An unexpected error occurred.";
    }

    _setLoading(false);
    return false;
  }

  Future<bool> loginStudent(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      
      if (userCredential.user != null) {
        // Save the uid as token and set role
        await SharePreService.saveToken(userCredential.user!.uid);
        await SharePreService.saveRole('student');
        _setLoading(false);
        return true;
      }

    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? "Authentication failed";
    } catch (e) {
      _errorMessage = "An unexpected error occurred.";
    }

    _setLoading(false);
    return false;
  }
}
