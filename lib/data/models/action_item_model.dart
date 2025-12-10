import '../../domain/entities/action_item.dart';

class ActionItemModel extends ActionItem {
  ActionItemModel({
    required super.title,
    required super.image,
  });

  factory ActionItemModel.fromJson(Map<String, dynamic> json) {
    return ActionItemModel(
      title: json['title'] ?? '',
      image: json['image'] ?? '',
    );
  }
}