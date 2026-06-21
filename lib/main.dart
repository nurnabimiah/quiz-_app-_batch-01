
import 'package:class_1/admin/admin_auth_screen.dart';
import 'package:class_1/admin/admin_home.dart';
import 'package:class_1/model/category_respone_model.dart';
import 'package:class_1/provider/auth_provider.dart';
import 'package:class_1/provider/counter_provider.dart';
import 'package:class_1/provider/navigation_provider.dart';
import 'package:class_1/provider/quiz_provider.dart';
import 'package:class_1/provider/theme_provider.dart';
import 'package:class_1/screens/add_quiz_screen.dart';
import 'package:class_1/screens/question_screen.dart';
import 'package:class_1/screens/quiz%20_result_screen.dart';
import 'package:class_1/screens/role_selection_screen.dart';
import 'package:class_1/utils/category_class.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final themeProvider = ThemeProvider();
  await themeProvider.loadTheme();
  runApp( MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterProvider()),
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => NavigationProvider()),
        ChangeNotifierProvider(create: (context) => QuizProvider()),
        ChangeNotifierProvider.value(value: themeProvider),
      ],
      child: const YourApp())
  );
}


class YourApp extends StatelessWidget{

  const YourApp ({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider = context.watch<ThemeProvider>();

    // TODO: implement build
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light ,

    );
  }


}

 final GoRouter appRouter = GoRouter(
     routes: [


       GoRoute(
           path: '/',
           builder: (context,state) => RoleSelectionScreen()
       ),



       GoRoute(
           path: '/admin_auth',
           builder: (context,state) => AdminAuthScreen()
       ),


       GoRoute(
           path: '/admin_home',
           builder: (context,state) => AdminHome()
       ),





       // GoRoute(
       //     path: '/',
       //     builder: (context,state) => NavigationScreen()
       // ),


       GoRoute(
           path: '/question',
           builder: (context,state) {
             final category = state.extra as TriviaCategory;
             return QuestionScreen(category: category);
           }
       ),

       GoRoute(
           path: '/add-quiz',
           builder: (context,state) => AddQuizScreen()
       ),

       GoRoute(
           path: '/result',
           builder: (context,state) {
             final category = state.extra as CategoryModel;
             return QuizResultScreen(category: category);
           }
       ),


     ]
 );


