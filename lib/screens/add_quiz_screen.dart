


import 'package:class_1/utils/category_class.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:class_1/provider/quiz_provider.dart';
import 'package:class_1/db_helper/quiz_db_helper.dart';

class AddQuizScreen extends StatefulWidget {
  const AddQuizScreen({super.key});

  @override
  State<AddQuizScreen> createState() => _AddQuizScreenState();
}

class _AddQuizScreenState extends State<AddQuizScreen> {

  final questionController = TextEditingController();
  final option1Controller = TextEditingController();
  final option2Controller = TextEditingController();
  final option3Controller = TextEditingController();
  final option4Controller = TextEditingController();



  final List<QuestionModel> questions = [];

  String? selectedCategoryId;
  int correctAnswer = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      final provider = context.read<QuizProvider>();
      if(provider.firebaseCategories.isEmpty){
        provider.fetchFirebaseCategories();
      }
    });
  }

  void saveQuestion() async {
    if (selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a category')));
      return;
    }
    
    if (questionController.text.isEmpty || 
        option1Controller.text.isEmpty || 
        option2Controller.text.isEmpty || 
        option3Controller.text.isEmpty || 
        option4Controller.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    final question = QuestionModel(
      questions: questionController.text,
      options: [
        option1Controller.text,
        option2Controller.text,
        option3Controller.text,
        option4Controller.text,
      ],
      correctAnswer: correctAnswer,
    );

    try {
      await QuizDbHelper.saveQuestion(selectedCategoryId!, question);
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Question saved successfully')));
        Navigator.pop(context);
      }
    } catch (e) {
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to save question: $e')));
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    final quizProvider = context.watch<QuizProvider>();
    final categories = quizProvider.firebaseCategories;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text('Add Quiz',style: TextStyle(color: Colors.white),),

        leading: IconButton(onPressed: (){
          Navigator.pop(context);
          },
            icon: Icon(Icons.arrow_back_ios,color: Colors.white,)
        ),
      ),


      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 50),
        child: SingleChildScrollView(
          child: Column(
          
            children: [

              DropdownButtonFormField<String>(
                  value: selectedCategoryId,
                  hint: const Text("Select Category"),
                  decoration: const InputDecoration(
                    labelText: "Select Category",
                    border: OutlineInputBorder(

                    )
                  ),
                  items: categories.map((category){
                    return DropdownMenuItem<String>(
                        value: category.id,
                        child: Text(category.name ?? '')
                    );

                  }).toList() ,
                  onChanged: (value){
                    setState(() {
                      selectedCategoryId = value;
                      print("========================== selected category: ${selectedCategoryId}");

                    });

                  }
              ),
          
          
          
          
               SizedBox(height: 25,),
          
              // Questions
              CustomTextformFiled(
                questionController: questionController,
                labelText: 'Question',),
          
              SizedBox(height: 10,),
          
          
              // options - 01
              CustomTextformFiled(
                  questionController: option1Controller,
                  labelText: "Option 1",
              ),
              SizedBox(height: 10,),
          
              //Option - 02
              CustomTextformFiled(
                questionController: option2Controller,
                labelText: 'Options 2',),
          
              SizedBox(height: 10,),
          
          
              // options - 03
              CustomTextformFiled(
                questionController: option3Controller,
                labelText: "Option 3",
              ),
              SizedBox(height: 10,),
          
          
              // options - 4
              CustomTextformFiled(
                questionController: option4Controller,
                labelText: "Option 4",
              ),
              SizedBox(height: 20,),
          
          
              // correct ans
              DropdownButtonFormField<int>(
                  decoration: InputDecoration(
                      labelText: "Correct Answer",
                      border: OutlineInputBorder(
          
                      )
                  ),
                  items: [
          
                    DropdownMenuItem(
                        value: 0,
                        child: Text("Option 1")
                    ),
                    DropdownMenuItem(
                        value: 1,
                        child: Text("Option 2")
                    ),
                    DropdownMenuItem(
                        value: 2,
                        child: Text("Option 3")
                    ),
                    DropdownMenuItem(
                        value: 3,
                        child: Text("Option 4")
                    ),
          
          
                  ],
                  onChanged: (value){
                    setState(() {
                      correctAnswer = value!;
                      print("========================== selected category: ${correctAnswer}");
          
                    });
          
                  }
              ),
              SizedBox(height: 20,),
          
          
              // Button
          
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                    onPressed: (){
                      saveQuestion();
                    },
                    child: Text("Save Quiz")
                ),
              )
          
          
          
          
          
          
          
          
          
            ],
          
          ),
        ),
      ),






    );
  }
}

class CustomTextformFiled extends StatelessWidget {

  final TextEditingController questionController;
  final String labelText;

  const CustomTextformFiled({
    super.key,
    required this.questionController,
    required this.labelText
  });



  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: questionController,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder()
      ),

    );
  }
}
