class ActionModel {
  final String title;
  final String image;

  ActionModel({
    required this.title,
    required this.image,
  });

  factory ActionModel.fromJson(Map<String, dynamic> json) {
    return ActionModel(
      title: json['title'],
      image: json['image'],
    );
  }
}