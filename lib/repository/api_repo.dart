import 'dart:convert';
import 'package:block_cubit_practice/Api_Model/api_model.dart';
import 'package:http/http.dart' as http;

class ApiRepository {
  //Receive data from server using api
  Future<List<ApiModel>> fetchData() async {
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> responseList = jsonDecode(response.body);
        return responseList.map((json) => ApiModel.fromjson(json)).toList();
      } else {
        throw Exception("Data Not found");
      }
    } catch (e) {
      throw Exception("Data Not found, Error: $e");
    }
  }


  //Sent data to server using api
  Future<int> sendData(String body, String title) async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body:jsonEncode(
           {
          'body': body, 
          'title': title, 
          'userId': 1
          }
          ),
      );
      print(response.statusCode);
      return response.statusCode;
    } catch (e) {
      throw Exception("Server not found... error is : $e");
    }
  }
}
