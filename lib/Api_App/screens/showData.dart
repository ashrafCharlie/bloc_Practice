
import 'package:block_cubit_practice/Api_Model/api_model.dart';
import 'package:block_cubit_practice/bloc/fetchBloc/fetch_data_block_bloc.dart';
import 'package:block_cubit_practice/bloc/fetchBloc/fetch_data_block_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Showdata extends StatelessWidget {
  const Showdata({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[700],
        title: Text("Api call Using Block"),
        centerTitle: true,
      ),
      body: BlocConsumer<FetchDataBlockBloc, FetchDataBlockState>(
        listener: (context, state) {
          if (state is DataLoadError) {
            showDialog(
              context: context,
              builder: (context) =>
                  AlertDialog(content: Text(state.dataLoadError.toString())),
            );
          }
        },
        builder: (context, state) {
          if (state is Dataloading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is DataLoaded) {
            return ListView.builder(
              itemCount: state.fetchData.length,
              itemBuilder: (context, index) {
                final ApiModel currentPost = state.fetchData[index];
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
