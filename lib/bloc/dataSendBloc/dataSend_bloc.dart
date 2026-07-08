import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc_event.dart';
import 'package:block_cubit_practice/bloc/dataSendBloc/dataSend_bloc_state.dart';
import 'package:block_cubit_practice/repository/api_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DatasendBloc extends Bloc<DataSendBlocEvent, DatasendBlocState> {
  ApiRepository repo = ApiRepository();
  DatasendBloc() : super(Datafiledinit()) {
    on<SendData>((event, emit) async {
      emit(DataSending());
      try {
        final int statuscode = await repo.sendData(
          event.massegeBody,
          event.massegeTitle,
        );
        if (statuscode == 201) {
          emit(DataSendSuccesful());
          return;
        }
        emit(DataSendError(dataSendError: "Data not found.."));
      } catch (e) {
        emit(DataSendError(dataSendError: "An error occured.. Error: $e"));
      }
    });
  }
}
