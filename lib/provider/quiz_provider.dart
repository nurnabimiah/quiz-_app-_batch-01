
import 'dart:async';

import 'package:class_1/api/api_endpoints.dart';
import 'package:class_1/api/api_service.dart';
import 'package:class_1/db_helper/quiz_db_helper.dart';
import 'package:class_1/model/category_respone_model.dart';
import 'package:class_1/model/firebase_category.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../utils/category_class.dart';

class QuizProvider extends ChangeNotifier{

  final ApiService _apiService = ApiService();
  List<TriviaCategory> categories = [];
  bool isLoading = false;
  String? errorMessage;
  static const String _collectionCategory ='Categories';
  static final FirebaseFirestore _db = FirebaseFirestore.instance;


  Future<void> fetchCategories () async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try{

      final response = await _apiService.get(ApiEndpoints.openTdbCategoryUrl);
      if(response.statusCode == 200){
        final categoryResponse = CategoryResponseModel.fromJson(response.data);
        categories = categoryResponse.triviaCategories ?? [];
      } else{
        errorMessage = "Failed to load categories from APi";
      }
    }catch(e){
      errorMessage = "Failed to load categories : $e";
    } finally{
      isLoading = false;
      notifyListeners();
    }

  }


  Future<List<QuestionModel>> fetchQuestions(int amount,int category) async {
    try{

      final response = await _apiService.get(ApiEndpoints.openTdbQuestionUrl,
          queryParameters: {
            'amount': amount.toString(),
            'category': category.toString(),
          }
      );

      if(response.statusCode == 200){
        final List results = response.data['results'];
        return results.map((data){
          final String question = data['question'];
          final String correctAnswerStr = data['correct_answer'];
          final List<String> incorrectAnswers = List<String>.from(data["incorrect_answers"]);
          List<String> options = List<String>.from(incorrectAnswers);
          options.add(correctAnswerStr);
          options.shuffle();
          final int correctAnswerIndex = options.indexOf(correctAnswerStr);
          return QuestionModel(
              questions: question,
              options: options,
              correctAnswer: correctAnswerIndex
          );

        }).toList();

      }
      else{
        throw Exception("Failed to fetch questions");
      }


    }catch(e){
      throw Exception("Error fetching questions: $e");


    }


  }

  List<FirebaseCategory> firebaseCategories = [];
  StreamSubscription? _categoriesSubscription;


  void  fetchFirebaseCategories() {
    isLoading = true;
    errorMessage = null;
    notifyListeners();


    _categoriesSubscription?.cancel();
    _categoriesSubscription = QuizDbHelper.getAllCateories().listen((snapshot) async {
      List<FirebaseCategory> tempCategories = [];

      for (var doc in snapshot.docs) {
        final data = doc.data();
        
        int count = await QuizDbHelper.getQuestionCount(doc.id);

        tempCategories.add(FirebaseCategory(
            id: doc.id,
            name: data["name"],
            questionCount: count
        ));
      }
      firebaseCategories = tempCategories;
      isLoading = false;
      notifyListeners();
    } ,onError: (e){
      errorMessage = "Failed to load categories : $e";
      isLoading = false;
      notifyListeners();

    });

  }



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


















  // List<CategoryModel> categories = [
  //
  //   CategoryModel(
  //       name: "Science",
  //       icon: Icons.science,
  //       questions: [
  //
  //         QuestionModel(
  //           questions: "What is the capital of Bangladesh?",
  //           options: ["Dhaka", "Chittagong", "Sylhet", "Barisal"],
  //           correctAnswer: 0,
  //         ),
  //
  //
  //         QuestionModel(
  //           questions: "What is the capital of Bangladesh?",
  //           options: ["Dhaka", "Chittagong", "Sylhet", "Barisal"],
  //           correctAnswer: 0,
  //         ),
  //
  //
  //         QuestionModel(
  //           questions: "What is the capital of Bangladesh?",
  //           options: ["Dhaka", "Chittagong", "Sylhet", "Barisal"],
  //           correctAnswer: 0,
  //         )
  //
  //
  //
  //
  //       ]
  //
  //   ),
  //
  //
  //   CategoryModel(
  //       name: "Math",
  //       icon: Icons.calculate,
  //       questions: []
  //   ),
  //
  //   CategoryModel(
  //       name: "Bangla",
  //       icon: Icons.menu_book,
  //       questions: []
  //   )
  //
  // ];


  Map<int,int> selectedOptions = {};

  void selectOption(int questionIndex, int optionIndex) {
    selectedOptions[questionIndex] = optionIndex;
    notifyListeners();
  }


  // result

  int calculateScore ( CategoryModel category){
    int score = 0;
     for(int i = 0; i<category.questions.length; i++){
       if(selectedOptions[i] == category.questions[i].correctAnswer){
         score ++;
       }

     }

    return score;


  }

  // Quiz data reset

   void resetQuiz (){
    selectedOptions.clear();
    notifyListeners();

   }




}
