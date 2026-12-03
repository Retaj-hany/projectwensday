class AuthModel {
  final String message;
  final bool status;
  Map ? data;
  AuthModel({required this.message, required this.status, this.data});
  factory AuthModel.fromjson(Map json) {
    return AuthModel(
      message: json["message"],
      status: json["status"],
      data: json["data"] ,
    );
  }
}