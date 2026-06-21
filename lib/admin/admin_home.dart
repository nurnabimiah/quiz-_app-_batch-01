


import 'package:class_1/provider/quiz_provider.dart';
import 'package:class_1/widget/category_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<QuizProvider>().fetchFirebaseCategories();
    });

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Home'),),

      body: Consumer<QuizProvider>(
        builder: (context,quizProvider,child) {

          if(quizProvider.isLoading){
            return Center(child: CircularProgressIndicator(),);
          }

          final categories = quizProvider.firebaseCategories;
          return ListView.builder(
              itemCount:  categories.length,
              itemBuilder: (context,index){
                final category  = categories[index];
                return CategoryCard(
                    title: category.name ?? '',
                    subTitle: 'Next Class',
                    iconData: Icons.book,
                    onTap: (){}
                );
              }
          );
        }
      ),



    );
  }
}
