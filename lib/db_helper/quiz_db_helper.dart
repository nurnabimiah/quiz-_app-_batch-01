



 import 'package:cloud_firestore/cloud_firestore.dart';

class QuizDbHelper {

   static final FirebaseFirestore _db = FirebaseFirestore.instance;
   static const String _collectionCategory ='Categories';
   
    
   static Stream<QuerySnapshot<Map<String,dynamic>>> getAllCateories () =>
       _db.collection( _collectionCategory).snapshots();



   
   



   






 }