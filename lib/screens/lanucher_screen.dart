



import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../utils/share_pref_service/share_pref_service.dart';

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({Key? key}) : super(key: key);

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    // Wait for 2 seconds to show splash screen
    await Future.delayed(const Duration(seconds: 2));

    final token = await SharePreService.getToken();
    final role = await SharePreService.getRole();

    if (mounted) {
      if (token != null && token.isNotEmpty) {
        if (role == 'admin') {
          context.go('/admin_home');
        } else {
          // Defaults to student if there's a token
          context.go('/student');
        }
      } else {
        context.go('/role_selection');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.quiz,
              size: 100,
              color: Colors.white,
            ),
            SizedBox(height: 20),
            Text(
              'Quizi',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 40),
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}