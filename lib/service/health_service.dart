import 'api_service.dart';

class HealthService {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> saveHealthProfile(List<String> conditionIds) async {
    // TODO (backend): confirm the real endpoint path — matches section 4
    // of the API contract doc (PUT /users/me/health-profile).
    return await _apiService.put('/health-profile/', {'condition_ids': conditionIds});
  }
}