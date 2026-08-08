import 'package:flutter/material.dart';
import 'core/config/theme/app_theme.dart';
import 'core/di/injections.dart';
import 'core/routes/app_router.dart';

void main() async{
  await setupServiceLocator(); 
  runApp(const SouqApp());
}

class SouqApp extends StatelessWidget {
  const SouqApp({super.key});

  @override

  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'سوق',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}
