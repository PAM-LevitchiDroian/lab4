import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/app_header.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/service_grid.dart';
import '../widgets/speciality_section.dart';
import '../widgets/specialists_section.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inițializează controller-ul
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          // Arată loading indicator
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: controller.loadData,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header cu date din controller
                  if (controller.user.value != null)
                    AppHeader(
                      name: controller.user.value!.name,
                      location: controller.user.value!.location,
                      profileImage: controller.user.value!.profileImage,
                    ),
                  const SizedBox(height: 16),
                  const SearchBarWidget(),
                  
                  // Service Grid cu date din controller
                  ServiceGrid(actions: controller.actions),
                  
                  const SizedBox(height: 16),
                  
                  // Specialities cu date din controller
                  SpecialitySection(specialities: controller.specialities),
                  
                  const SizedBox(height: 16),
                  
                  // Specialists cu date din controller
                  SpecialistsSection(specialists: controller.specialists),
                  
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}