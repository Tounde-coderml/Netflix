import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({Dio? dio}) : dio = dio ?? _createDio();

  final Dio dio;

  static Dio _createDio() {
    return Dio(
      BaseOptions(
        baseUrl: "https://api.themoviedb.org/3",
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiNzZmMTZkZTYyMjk0YzkwMmYxOWMwZjkwZDNmNzY0MyIsIm5iZiI6MTc5Njg5MzUzNy42OTI5OTk4LCJzdWIiOiI2YjFhNmI2MWJlNDM3ZTA5NjE1YjIxN2MiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.43bu3DapVEzCiur6ajs1j3Jpw3PXFAeug5SbF7eAGa0",
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );
  }

  // GET
  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(endpoint, queryParameters: queryParameters);
  }

  // POST
  Future<Response> post(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.post(endpoint, data: data);
  }

  // PUT
  Future<Response> put(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.put(endpoint, data: data);
  }

  // PATCH
  Future<Response> patch(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.patch(endpoint, data: data);
  }

  // DELETE
  Future<Response> delete(String endpoint) async {
    return await dio.delete(endpoint);
  }
}
