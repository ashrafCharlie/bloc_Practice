import 'package:block_cubit_practice/bloc/api_bloc.dart';
import 'package:block_cubit_practice/bloc/api_event.dart';
import 'package:block_cubit_practice/bloc/api_state.dart';
import 'package:block_cubit_practice/Api_Model/api_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Showdata extends StatelessWidget {
  const Showdata({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ApiBloc>().add(LoadData());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[700],
        title: Text("Api call Using Block"),
        centerTitle: true,
      ),
      body: BlocConsumer<ApiBloc, ApiState>(
        listener: (context, state) {
          if (state is ApiError) {
            showDialog(
              context: context,
              builder: (context) =>
                  AlertDialog(content: Text(state.errorMsg.toString())),
            );
          }
        },
        builder: (context, state) {
          if (state is ApiLoding) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ApiLodded) {
            return ListView.builder(
              itemCount: state.post.length,
              itemBuilder: (context, index) {
                final ApiModel currentPost = state.post[index];
                return Card(
                  margin: EdgeInsets.all(15.0),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(currentPost.id.toString()),
                    ),
                    title: Text(currentPost.title),
                    subtitle: Text(currentPost.body),
                    
                  ),
                );
              },
            );
          }
          return Center(child: Text("No data Found"));
        },
      ),
    );
  }
}
