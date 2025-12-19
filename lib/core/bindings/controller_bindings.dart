import 'package:get/get.dart';

import '../../controller/data_controller.dart';
import '../../controller/nav_bar_controller.dart';

class ControllerBinder extends Bindings {
  @override
  void dependencies() {
    Get.put(NavigationController(), permanent: true); // Use put instead of lazyPut
    Get.put(DataController(), permanent: true);
  }
}