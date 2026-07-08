import 'package:block_cubit_practice/Api_App/screens/home_screen.dart';
import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc.dart';
import 'package:block_cubit_practice/bloc/fetchBloc/fetch_data_block_bloc.dart';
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
      home: MultiBlocProvider(
        providers: [
        BlocProvider(
          create: (context) => FetchDataBlockBloc()..add(LoadData()),
        ),
        BlocProvider(create: (context)=> DatasendBloc())
      ], child: HomeScreen())
    );
  }
}
