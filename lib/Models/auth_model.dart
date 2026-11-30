class AuthModel {
  const AuthModel({
    required this.status,
    this.data,
    required this.message,
  });
  final bool status;
  final String message;
  final Map<String, dynamic>? data;
  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      data: json["data"],
      message: json["message"],
    );
  }
}
