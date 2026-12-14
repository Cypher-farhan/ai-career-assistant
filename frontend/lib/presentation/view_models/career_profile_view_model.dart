import 'package:get/get.dart';
import '../../core/network/api_service.dart';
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
    on ApiException catch (e) {
      if (e.statusCode == 404) { profile.value = null; }
      else { error.value = e.toString(); }
    } catch (e) { error.value = e.toString(); }
    finally { isLoading.value = false; }
  }
  Future<bool> saveProfile(CareerProfileModel value, {required bool creating}) async {
    if (isSaving.value || isLoading.value) return false;
    isSaving.value = true;
    try { profile.value = await repository.saveProfile(value, creating: creating); return true; }
    catch (e) { Get.snackbar('Unable to save', e.toString()); return false; }
    finally { isSaving.value = false; }
  }
  Future<void> deleteProfile() async {
    if (isSaving.value || isLoading.value) return;
    isSaving.value = true;
    try {
      await repository.deleteProfile();
      profile.value = null;
      error.value = '';
      Get.snackbar('Success', 'Profile deleted successfully');
    } on ApiException catch (e) {
      if (e.statusCode == 404) { profile.value = null; error.value = ''; }
      else { Get.snackbar('Unable to delete', e.toString()); }
    } catch (e) { Get.snackbar('Unable to delete', e.toString()); }
    finally { isSaving.value = false; }
  }
}
