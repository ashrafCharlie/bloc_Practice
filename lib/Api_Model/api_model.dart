class ApiModel {
  final int id;
  final String title;
  final String body;
  ApiModel({required this.id, required this.title, required this.body});

  factory ApiModel.fromjson(Map<String, dynamic> json  ) {
    return ApiModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? ''
      );
  }
}
