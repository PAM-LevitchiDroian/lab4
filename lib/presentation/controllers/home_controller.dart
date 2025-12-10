import 'package:get/get.dart';
import '../../core/usecase/usecase.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/action_item.dart';
import '../../domain/entities/speciality.dart';
import '../../domain/entities/specialist.dart';
import '../../domain/usecases/get_medicine_feed.dart';

class HomeController extends GetxController {
  final GetMedicineFeed getMedicineFeed;

  HomeController({required this.getMedicineFeed});

  var isLoading = true.obs;
  var user = Rxn<User>();
  var actions = <ActionItem>[].obs;
  var specialities = <Speciality>[].obs;
  var specialists = <Specialist>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      final feedData = await getMedicineFeed(NoParams());
      
      user.value = feedData.user;
      actions.value = feedData.actions;
      specialities.value = feedData.specialities;
      specialists.value = feedData.specialists;
      
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data: $e');
    } finally {
      isLoading.value = false;
    }
  }
}