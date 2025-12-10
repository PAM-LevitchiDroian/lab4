import 'user.dart';
import 'action_item.dart';
import 'speciality.dart';
import 'specialist.dart';

class FeedData {
  final User user;
  final List<ActionItem> actions;
  final List<Speciality> specialities;
  final List<Specialist> specialists;

  FeedData({
    required this.user,
    required this.actions,
    required this.specialities,
    required this.specialists,
  });
}