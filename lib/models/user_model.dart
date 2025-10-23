class UserModel {
  final String name;
  final String location;
  final String profileImage;

  UserModel({
    required this.name,
    required this.location,
    required this.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      location: json['location'],
      profileImage: json['profile_image'],
    );
  }
}