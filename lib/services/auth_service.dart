// import 'api_service.dart';

// class AuthService {
//   final ApiService _apiService = ApiService();

//   Future<Map<String, dynamic>>login(String email, String password) async {
//     return await _apiService.post(
//       '/auth/login/',
//       {
//         'email': email,
//         'password': password,
//       },
//     );
//   }


//   Future<Map<String, dynamic>> register({
//     required String fistName,
//     required String lastName,
//     required String email,
//     required String password,
//     required String confirmPassword,
//   }) async {
//     return await _apiService.post(
//       '/auth/register/', 
//       {
//         'fist_name': fistName,
//         'last_name':lastName,
//         'userName':fistName + lastName,
//         'email': email,
//         'password': password,
//         'confirm_password':confirmPassword,
//       },
//     );
//   }
// }