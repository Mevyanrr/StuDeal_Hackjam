class UserModel {
  final String uid;
  final String email;
  final String telp;
  final String university;

  UserModel({
    required this.uid,
    required this.email,
    required this.telp,
    required this.university,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'phoneNumber': telp,
      'university': university,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      telp: map['phoneNumber'] ?? '',
      university: map['university'] ?? '',
    );
  }
}
