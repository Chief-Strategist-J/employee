import 'package:employee/core/theme.dart';
import 'package:employee/features/employee/employee_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: enterpriseLightTheme,
      darkTheme: enterpriseDarkTheme,
      themeMode: ThemeMode.system,
      home: const EmployeePage(),
    );
  }
}
