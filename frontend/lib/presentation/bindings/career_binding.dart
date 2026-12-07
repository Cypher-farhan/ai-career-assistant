import 'package:get/get.dart';
import '../../core/network/api_service.dart';
import '../../data/repositories/career_repository.dart';
import '../view_models/career_profile_view_model.dart';
class CareerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiService(), permanent: true);
    Get.lazyPut(() => CareerRepository(apiService: Get.find<ApiService>()));
    Get.lazyPut(() => CareerProfileViewModel(repository: Get.find<CareerRepository>()));
  }
}
