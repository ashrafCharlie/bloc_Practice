import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc.dart';
import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc_event.dart';
import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc_state.dart';
import 'package:block_cubit_practice/components/myButton.dart';
import 'package:block_cubit_practice/components/myTextfiled.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DatasendingScreen extends StatelessWidget {
  DatasendingScreen({super.key});

  final TextEditingController _massegeController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Data to The server!!")),
      body: Center(
        child: BlocConsumer<DatasendBloc, DatasendBlocState>(
          listener: (context, state) {
            if (state is DataSendSuccesful) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Data Send Suceessful")));
              _massegeController.clear();
              _titleController.clear();
              return;
            }
            if (state is DataSendError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.dataSendError)));
              return;
            }
          },
          builder: (context, state) {
            if (state is DataSending) {
              return Center(child: CircularProgressIndicator());
            }
         
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Mytextfiled(
                    controller: _massegeController,
                    lebel: "Write Something..",
                  ),
                  SizedBox(height: 15.0),
                  Mytextfiled(
                    controller: _titleController,
                    lebel: "Give it a title..",
                  ),
                  SizedBox(height: 15.0),
                  Mybutton(
                    buttonText: "Send",
                    ontap: () {
                      if (_massegeController.text.isEmpty ||
                          _titleController.text.isEmpty) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text("Empty filed")));
                        return;
                      }
                      context.read<DatasendBloc>().add(
                        SendData(
                          massegeBody: _massegeController.text,
                          massegeTitle: _titleController.text,
                        ),
                      );
                    },
                  ),
                ],
              );
             
          },
        ),
      ),
    );
  }
}
