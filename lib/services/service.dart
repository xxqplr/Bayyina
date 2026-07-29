import 'package:dio/dio.dart';

/// One shared place for every call to the FastAPI backend.
/// Screens call methods on this class — they never touch Dio directly.
/// Swap the baseUrl once your teammate deploys the real backend.
class ApiService {
  ApiService._internal();
  static final ApiService instance = ApiService._internal();
  factory ApiService() => instance;

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.bayyinah.app/v1', // TODO: replace with real URL
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  /// Call once after login/register succeeds, so every future request
  /// is authenticated automatically.
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    final response = await _dio.post('/auth/register', data: {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'password': password,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<List<dynamic>> fetchHealthConditions() async {
    final response = await _dio.get('/health-conditions');
    return response.data['conditions'] as List<dynamic>;
  }

  Future<void> saveHealthProfile(List<String> conditionIds) async {
    await _dio.put('/users/me/health-profile', data: {
      'condition_ids': conditionIds,
    });
  }

  Future<Map<String, dynamic>> verifyClaim({
    required String inputMethod, // "text" | "link" | "image"
    required String content,
    String? sourceUrl,
  }) async {
    final response = await _dio.post('/claims/verify', data: {
      'input_method': inputMethod,
      'content': content,
      'source_url': sourceUrl,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchHistory({int page = 1, int pageSize = 20}) async {
    final response = await _dio.get('/claims/history', queryParameters: {
      'page': page,
      'page_size': pageSize,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> fetchClaim(String claimId) async {
    final response = await _dio.get('/claims/$claimId');
    return response.data as Map<String, dynamic>;
  }
}