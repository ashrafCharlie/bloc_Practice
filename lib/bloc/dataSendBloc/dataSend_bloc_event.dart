abstract class DataSendBlocEvent {}

class SendData extends DataSendBlocEvent {
  final String massegeBody;
  final String massegeTitle;
  SendData({required this.massegeBody, required this.massegeTitle});
}
