class UserModel {
  final String id;
  final String username;
  final String email;
  final String? profileImage;
  final bool darkMode;
  final bool isDone;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.darkMode = false,
    this.profileImage,
    this.isDone = false,
  });

  //firestore göndermek için
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'profileImage': profileImage,
      'darkMode': darkMode,
      'isDone': isDone,
    };
  }

  //gelen veriyi map'e çevirmek için
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      username: map['username'],
      email: map['email'],
      profileImage: map['profileImage'],
      darkMode: map['darkMode'] ?? false,
      isDone: map['isDone']
    );
  }
}
