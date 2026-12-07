import 'package:get/get.dart';
import '../../data/models/career_profile_model.dart';
import '../../data/repositories/career_repository.dart';
class CareerProfileViewModel extends GetxController {
  final CareerRepository repository;
  CareerProfileViewModel({required this.repository});
  final profile = Rxn<CareerProfileModel>();
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  @override
  void onInit() { super.onInit(); fetchProfile(); }
  Future<void> fetchProfile() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await repository.getCareerProfile();
      if (!isClosed) profile.value = result;
    } catch (e) {
      if (!isClosed) errorMessage.value = e.toString().replaceFirst('Exception: ', '');
    } finally { if (!isClosed) isLoading.value = false; }
  }
}
