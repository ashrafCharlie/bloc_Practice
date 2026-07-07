import 'package:block_cubit_practice/Api_Model/api_model.dart';

abstract class ApiState {}


class ApiLoding extends ApiState {}

class ApiLodded extends ApiState {
  final List<ApiModel> post;
  ApiLodded(this.post);
}

class ApiError extends ApiState {
  final String errorMsg;
  ApiError(this.errorMsg);
}
