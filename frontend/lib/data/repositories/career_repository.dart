import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_service.dart';
import '../models/career_profile_model.dart';
class CareerRepository {
  final ApiService apiService;
  CareerRepository({required this.apiService});
  Future<CareerProfileModel> getCareerProfile() async {
    final data = await apiService.getApi(ApiEndpoints.profile);
    if (data is! Map<String, dynamic>) throw const FormatException('Invalid profile response');
    return CareerProfileModel.fromJson(data);
  }
}
