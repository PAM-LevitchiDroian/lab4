import 'package:get/get.dart';
import '../models/user_model.dart';
import '../models/action_model.dart';
import '../models/speciality_model.dart';
import '../models/specialist_model.dart';
import '../services/data_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var user = Rxn<UserModel>();
  var actions = <ActionModel>[].obs;
  var specialities = <SpecialityModel>[].obs;
  var specialists = <SpecialistModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      
      final data = await DataService.getMedicineFeed();
      
      user.value = UserModel.fromJson(data['user']);
      
      final actionsList = data['actions'] as List;
      actions.value = actionsList.map((json) => ActionModel.fromJson(json)).toList();
      
      final specialitiesList = data['specialities'] as List;
      specialities.value = specialitiesList.map((json) => SpecialityModel.fromJson(json)).toList();
      
      final specialistsList = data['specialists'] as List;
      specialists.value = specialistsList.map((json) => SpecialistModel.fromJson(json)).toList();
      
      isLoading.value = false;
    } catch (e) {
      // ignore: avoid_print
      print('Error loading data: $e');
      isLoading.value = false;
      Get.snackbar('Error', 'Failed to load data: $e');
    }
  }
}