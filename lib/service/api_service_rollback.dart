// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import '../../session.dart';


// class ApiService {
//   static const String baseUrl = "http://127.0.0.1:8000/api";
// Future<Map<String, dynamic>> post(
//   String endpoint,
//    Map<String, dynamic> body)
//     async 
// {   
//   final url = Uri.parse('$baseUrl$endpoint');
// try{
//   final response= await http.post(
//     url,
//     headers: {
//       "Content-Type":"application/json",
//       "Accept":"application/json",

//     },
//     body: jsonEncode(body),
  
//   );
//   return _processResponse(response);
// }
// catch (e) {
//       throw Exception('response: $e');
//     }

// }
// Future<Map<String, dynamic>> get(String endpoint) async {
//     final url = Uri.parse('$baseUrl$endpoint');

//     try {
//       final response = await http.get(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//           'Accept': 'application/json',
//         },
//       );

//       return _processResponse(response);
//     } catch (e) {
//       throw Exception('respose: $e');
//     }
//   }
// Map<String, dynamic> _processResponse(http.Response response) {

//     final data = jsonDecode(response.body);
//     data['status_code'] = response.statusCode;
//     if (response.statusCode >= 200 &&
//         response.statusCode < 300) {
//       return data;
//     }

//     throw Exception(
//       data["detail"] ?? "Request failed"
//     );
//   }

// }



