import 'package:flutter/material.dart';
import 'Screens/Auth/Login.dart';
import 'Screens/Auth/Register.dart';
import 'Screens/categories/categories_list.dart';
import 'package:provider/provider.dart';
import 'providers/category_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CategoryProvider>(
            create: (context) => CategoryProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Welcome to Flutter',
        home: Login(),
        routes: {
          '/login': (context) => Login(),
          '/register': (context) => Register(),
          '/categories': (context) => const CategoriesList(),
        },
      ),
    );
  }
}