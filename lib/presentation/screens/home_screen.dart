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
    // 1. Folosim Get.find() pentru că AppBinding a injectat deja controller-ul
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Obx(() {
          // 2. Gestionăm starea de încărcare
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: controller.loadData,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  if (controller.user.value != null)
                    AppHeader(
                      name: controller.user.value!.name,
                      location: controller.user.value!.location,
                      profileImage: controller.user.value!.profileImage,
                    ),
                  
                  const SizedBox(height: 16),
                  
                  // Search Bar
                  const SearchBarWidget(),
                  
                  // 3. Service Grid
                  // Adăugăm .toList() pentru a converti RxList<ActionItem> în List<ActionItem>
                  ServiceGrid(actions: controller.actions.toList()),
                  
                  const SizedBox(height: 16),
                  
                  // 4. Speciality Section
                  // Adăugăm .toList()
                  SpecialitySection(specialities: controller.specialities.toList()),
                  
                  const SizedBox(height: 16),
                  
                  // 5. Specialists Section
                  // Adăugăm .toList()
                  SpecialistsSection(specialists: controller.specialists.toList()),
                  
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