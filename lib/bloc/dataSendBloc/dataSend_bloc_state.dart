abstract class DatasendBlocState {}

class Datafiledinit extends DatasendBlocState{}
class DataSending extends DatasendBlocState {}

class DataSendSuccesful extends DatasendBlocState {}

class DataSendError extends DatasendBlocState {
  final String dataSendError;
  DataSendError({required this.dataSendError});
}
