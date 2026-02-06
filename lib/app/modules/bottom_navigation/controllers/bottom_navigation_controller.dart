import 'package:get/get.dart';

class BottomNavigationController extends GetxController {
  //TODO: Implement BottomNavigationController

  final count = 0.obs;
  final initialIndex = 2.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void updateIndex(int index) {
    initialIndex.value = index;
  }
}
