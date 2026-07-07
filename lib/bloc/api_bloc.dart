
import 'package:block_cubit_practice/bloc/api_event.dart';
import 'package:block_cubit_practice/bloc/api_state.dart';
import 'package:block_cubit_practice/Api_Model/api_model.dart';
import 'package:block_cubit_practice/repository/api_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ApiBloc extends Bloc<ApiEvent, ApiState> {
  final ApiRepository apirepo = ApiRepository();
  ApiBloc() : super(ApiLoding()) {
    on<LoadData>((event, emit) async {
      emit(ApiLoding());
      try {
        final List<ApiModel> apidatalist = await apirepo.fetchData();
        emit(ApiLodded(apidatalist));
      } catch (e) {
        emit(ApiError("Server Failed....Error: ${e.toString()}"));
      }
    });
  }
}
