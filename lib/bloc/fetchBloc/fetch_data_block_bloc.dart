
import 'package:block_cubit_practice/Api_Model/api_model.dart';
import 'package:block_cubit_practice/bloc/fetchBloc/fetch_data_block_state.dart';
import 'package:block_cubit_practice/repository/api_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fetch_data_block_event.dart';

class FetchDataBlockBloc
    extends Bloc<FetchDataBlockEvent, FetchDataBlockState> {
  ApiRepository apirepo = ApiRepository();
  FetchDataBlockBloc() : super(Dataloading()) {
    on<LoadData>((event, emit) async {
      emit(Dataloading());
      try {
        final List<ApiModel> apidatalist = await apirepo.fetchData();
        if (apidatalist.isEmpty)return emit(DataLoadError(dataLoadError: "No Data Found"));
        emit(DataLoaded(fetchData: apidatalist));
      } catch (e) {
        emit(DataLoadError(dataLoadError: "Some error occured, Error: $e"));
      }
    });
  }
}
