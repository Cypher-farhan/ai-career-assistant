import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_service.dart';
import '../models/career_profile_model.dart';
class CareerRepository {
  final ApiService api;
  CareerRepository(this.api);
  Future<CareerProfileModel> fetchProfile() async => CareerProfileModel.fromJson(await api.get(ApiEndpoints.profile));
  Future<CareerProfileModel> saveProfile(CareerProfileModel profile) async {
    final result = await api.post(ApiEndpoints.profile, profile.toJson());
    if (result['status'] != true) throw Exception(result['message'] ?? 'Save failed');
    return CareerProfileModel.fromJson(result['data'] as Map<String, dynamic>);
  }
}
