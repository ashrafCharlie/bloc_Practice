import 'package:block_cubit_practice/Api_App/screens/dataSending_screen.dart';
import 'package:block_cubit_practice/Api_App/screens/showData.dart';
import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc.dart';
import 'package:block_cubit_practice/bloc/fetchBloc/fetch_data_block_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("welcome home"),
            SizedBox(height: 25.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: BlocProvider.of<FetchDataBlockBloc>(context),
                      child: Showdata(),
                    ),
                  ),
                );
              },
              child: Text("Show Data from server "),
            ),
            SizedBox(height: 25.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BlocProvider.value(value:BlocProvider.of<DatasendBloc>(context) ,child: DatasendingScreen(),)),
                );
              },
              child: Text("send Data to server "),
            ),
          ],
        ),
      ),
    );
  }
}
