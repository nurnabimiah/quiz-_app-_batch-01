import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../db_helper/quiz_db_helper.dart';
import '../provider/auth_provider.dart';
import '../provider/quiz_provider.dart';
import '../utils/category_class.dart';
import '../widget/category_widget.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({Key? key}) : super(key: key);

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuizProvider>().fetchFirebaseCategories();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        centerTitle: true,
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await context.read<AuthProvider>().logoutAdmin();
              if (context.mounted) {
                context.go('/role_selection');
              }
            },
          )
        ],
      ),


      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push("/add-quiz").then((_) {
            // Refresh categories on return just in case
            if (mounted) {
              context.read<QuizProvider>().fetchFirebaseCategories();
            }
          });
        },
        label: const Text('Add Quiz'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.indigo,
      ),




      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Manage Categories",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Consumer<QuizProvider>(
                  builder: (context, quizProvider, child) {
                    if (quizProvider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (quizProvider.errorMessage != null && quizProvider.firebaseCategories.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Error: ${quizProvider.errorMessage}",
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 15),
                            ElevatedButton(
                              onPressed: () => quizProvider.fetchFirebaseCategories(),
                              child: const Text("Retry"),
                            )
                          ],
                        ),
                      );
                    }

                    final categories = quizProvider.firebaseCategories;

                    if (categories.isEmpty) {
                      return const Center(child: Text("No categories found in Firebase"));
                    }

                    return ListView.builder(
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        return CategoryCard(
                          title: category.name,
                          subTitle: "${category.questionCount} Questions",
                          iconData: Icons.admin_panel_settings,
                          onTap: () {
                            // Navigate to admin view of quizzes for this category
                            context.push("/admin_quiz_list", extra: category);
                          },
                        );
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
