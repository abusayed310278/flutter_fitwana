


import 'package:fitwnata_app/features/shop/controllers/shop_controller.dart';
import 'package:fitwnata_app/features/shop/services/cart_service.dart';
import 'package:get/get.dart';
class GuestModel{
  final bool isGuest;
  GuestModel({required this.isGuest});
}
class MainScreenController extends GetxController {
  // .obs makes this variable reactive.
  Rx<GuestModel> isGuestMode = GuestModel(isGuest: false).obs;
  var selectedIndex = 0.obs;
  @override
  void onInit() {
    if (Get.arguments != null) {
      final guestModel = Get.arguments as GuestModel;
      if (guestModel.isGuest==true) {
        isGuestMode.value = guestModel;
        print("what do i got here${isGuestMode.value}");
      }
    }
    Get.put(ShopController(), permanent: true); // keep it alive
    super.onInit();
  }
  // Method to update the index when a tab is tapped.
  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }
  // initializeCartService()async{
  //   // Initialize cart service
  //   try {
  //     await Get.putAsync(() => CartService().init());
  //   } catch (e) {
  //     print('Error initializing CartService: $e');
  //   }
  //
  // }
}