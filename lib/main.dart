import 'package:block_cubit_practice/Api_App/screens/home_screen.dart';
import 'package:block_cubit_practice/bloc/api_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => ApiBloc(),
        child: HomeScreen(),
      ),
    );
  }
}
