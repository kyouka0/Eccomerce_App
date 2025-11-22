class AuthModel {
  final String massege;
  final bool status;
  final int userid;

  AuthModel({
    required this.massege,
    required this.status,
    required this.userid,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      massege: json["message"],
      status: json["status"],
      userid: json["userId"],
    );
  }
}
