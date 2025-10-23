class SpecialistModel {
  final int id;
  final String name;
  final String speciality;
  final double rating;
  final bool available;
  final String image;

  SpecialistModel({
    required this.id,
    required this.name,
    required this.speciality,
    required this.rating,
    required this.available,
    required this.image,
  });

  factory SpecialistModel.fromJson(Map<String, dynamic> json) {
    return SpecialistModel(
      id: json['id'],
      name: json['name'],
      speciality: json['speciality'],
      rating: json['rating'].toDouble(),
      available: json['available'],
      image: json['image'],
    );
  }
}