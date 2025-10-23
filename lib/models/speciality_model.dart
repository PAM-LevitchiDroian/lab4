class SpecialityModel {
  final int id;
  final String name;
  final String icon;

  SpecialityModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
    );
  }
}