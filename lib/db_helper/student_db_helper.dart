import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/student_model.dart';

class StudentDbHelper {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const _collectionStudents = 'students';

  static Future<void> addNewStudents(StudentModel studentModel){
    return _db.collection(_collectionStudents).doc(studentModel.uid).set(studentModel.toMap());
  }
}
