import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'presentation/bindings/career_binding.dart';
import 'presentation/views/career_profile_view.dart';
void main() => runApp(const CareerApp());
class CareerApp extends StatelessWidget {
  const CareerApp({super.key});
  @override
  Widget build(BuildContext context) => GetMaterialApp(title:'AI Career Assistant', debugShowCheckedModeBanner:false, theme:AppTheme.light, initialBinding:CareerBinding(), home:const CareerProfileView());
}
