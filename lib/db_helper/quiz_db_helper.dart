



 import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/category_class.dart';

class QuizDbHelper {

   static final FirebaseFirestore _db = FirebaseFirestore.instance;
   static const String _collectionCategory ='Categories';
   
    
   static Stream<QuerySnapshot<Map<String,dynamic>>> getAllCateories () =>
       _db.collection( _collectionCategory).snapshots();



   static Future<void> saveQuestion(String categoryId, QuestionModel question) async {
     await _db.collection(_collectionCategory)
         .doc(categoryId)
         .collection('Questions')
         .add({
       'question': question.questions,
       'options': question.options,
       'correctAnswer': question.correctAnswer,
     });



   }

   static Future<int> getQuestionCount(String categoryId) async {
     final snapshot = await _db.collection(_collectionCategory)
         .doc(categoryId)
         .collection('Questions')
         .count()
         .get();
     return snapshot.count ?? 0;
   }

   static Future<List<QuestionModel>> getQuestions(String categoryId) async {
     final snapshot = await _db.collection(_collectionCategory)
         .doc(categoryId)
         .collection('Questions')
         .get();

     return snapshot.docs.map((doc) {
       final data = doc.data();
       return QuestionModel(
         questions: data['question'] ?? '',
         options: List<String>.from(data['options'] ?? []),
         correctAnswer: data['correctAnswer'] ?? 0,
       );
     }).toList();
   }

   






 }