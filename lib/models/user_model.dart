class UserModel {
  final String id;
  final String name;
  final String email;

  UserModel({required this.id, required this.name, required this.email});

  //Convert model to map for storing in database
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'email': email};
  }

  //Convert map to model
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(id: map['id'], name: map['name'], email: map['email']);
  }
}
