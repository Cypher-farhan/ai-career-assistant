import 'package:get/get.dart';
import '../../data/models/career_profile_model.dart';
import '../../data/repositories/career_repository.dart';
class CareerProfileViewModel extends GetxController {
  final CareerRepository repository;
  CareerProfileViewModel(this.repository);
  final profile = Rxn<CareerProfileModel>();
  final isLoading = false.obs, isSaving = false.obs;
  final error = ''.obs;
  @override
  void onInit() { super.onInit(); fetchProfile(); }
  Future<void> fetchProfile() async {
    if (isLoading.value || isSaving.value) return;
    isLoading.value = true; error.value = '';
    try { profile.value = await repository.fetchProfile(); }
    catch (e) { error.value = e.toString(); }
    finally { isLoading.value = false; }
  }
  Future<bool> saveProfile(CareerProfileModel value) async {
    if (isSaving.value || isLoading.value) return false;
    isSaving.value = true;
    try { profile.value = await repository.saveProfile(value); return true; }
    catch (e) { Get.snackbar('Unable to save', e.toString()); return false; }
    finally { isSaving.value = false; }
  }
}
