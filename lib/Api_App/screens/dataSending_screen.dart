import 'package:block_cubit_practice/components/myButton.dart';
import 'package:block_cubit_practice/components/myTextfiled.dart';
import 'package:flutter/material.dart';

class DatasendingScreen extends StatelessWidget {
   DatasendingScreen({super.key});

 final TextEditingController _massegeController = TextEditingController();
 final TextEditingController _titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Data to The server!!")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Mytextfiled(controller: _massegeController,lebel:"Write Something.." ,),
            SizedBox(height: 15.0,),
              Mytextfiled(controller: _titleController,lebel:"Give it a title.." ,),
             SizedBox(height: 15.0,),
             Mybutton(
              buttonText: "Send",
              ontap: () {
                
              },
              
              ),
            ],
        ),
      ),
    );
  }
}
