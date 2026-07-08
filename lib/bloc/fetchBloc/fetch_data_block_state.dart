import 'package:block_cubit_practice/Api_Model/api_model.dart';

abstract class FetchDataBlockState {}

class Dataloading extends FetchDataBlockState {}

class DataLoaded extends FetchDataBlockState {
  final List<ApiModel> fetchData;
  DataLoaded({required this.fetchData});
}

class DataLoadError extends FetchDataBlockState {
  final String dataLoadError;
  DataLoadError({required this.dataLoadError});
}
