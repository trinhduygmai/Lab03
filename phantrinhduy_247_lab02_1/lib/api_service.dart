import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  final String baseUrl = "https://69dddf7f410caa3d47ba1b7f.mockapi.io/";

  Future<void> send(String endpoint, Map<String, dynamic> data) async {
    try {
      final Response response = await dio.post(
        "$baseUrl/$endpoint",
        data: data,
      );
      print(response.data);
    } catch (e) {
      print("Dio error: $e");
    }
  }
}
