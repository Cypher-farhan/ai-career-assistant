import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'presentation/bindings/career_binding.dart';
import 'presentation/views/career_profile_view.dart';
void main() { 
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const CareerAIApp()); 
  }
  
class CareerAIApp extends StatelessWidget {
  const CareerAIApp({super.key});
  @override
  Widget build(BuildContext context) => GetMaterialApp(title: 'AI Career Assistant', debugShowCheckedModeBanner: false, theme: AppTheme.lightTheme, initialBinding: CareerBinding(), home: const CareerProfileView());
}
