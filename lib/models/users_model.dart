class UserModel {
  final String username;

  UserModel({required this.username});

  Map<String, dynamic> toMap() {
    return {'username': username};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(username: map['username']);
  }
}