import 'package:dio/dio.dart';
import 'package:questionnaire/features/repository/auth_repository/simple_storage.dart';
import 'package:questionnaire/models/user.dart';

class AuthFailure implements Exception {
  final String message;
  final int? statusCode;
  AuthFailure(this.message, [this.statusCode]);
  @override
  String toString() => message;
}


abstract class AuthRepository {
  Future<User> getCurrentUser();
  Future<void> login({required String username, required String password});
  Future<String> refreshToken();
  Future<void> logout();
  Future<bool> isAuthenticated();
}

class AuthRepositoryImpl implements AuthRepository {
  final Dio client;
  final StorageInterface storage;

  AuthRepositoryImpl({required this.client, required this.storage});

  @override
  Future<User> getCurrentUser() async {
    final path = '/auth/me';
    final response = (await client.get(path)).data as Map<String, dynamic>;
    return User.fromJson(response);
  }

  @override
  Future<void> login({
    required String username,
    required String password,
  }) async {
    final path = '/auth/login';

   
      final response = await client.post(
        path,
        data: {'username': username, 'password': password},
        options: Options(
          validateStatus:  (_)=>true,
          contentType: Headers.formUrlEncodedContentType,
          headers: {'accept': 'application/json'},
          
        ),
      );
      if (response.statusCode == 400) {
        throw AuthFailure('Неправильный логин или пароль');
      }

      final responseData = response.data as Map<String, dynamic>;
      // Сохраняем оба токена
      await _saveTokens(
        accessToken: responseData['access_token'],
        refreshToken: responseData['refresh_token'],
      );

      // Устанавливаем auth header
      _setAuthHeader(responseData['access_token']);
    
  }

  @override
  Future<String> refreshToken() async {
    final refreshToken = await storage.read(key: 'refresh_token');

    if (refreshToken == null) {
      await logout();
      throw Exception('No refresh token available');
    }

    try {
      final path = '/auth/refresh-token';
      final response = await client.post(
        path,
        data: {'refresh_token': refreshToken},
      );

      final responseData = response.data as Map<String, dynamic>;
      final newAccessToken = responseData['access_token'];
      final newRefreshToken = responseData['refresh_token'];

      // Сохраняем ОБА новых токена
      await _saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );

      // Обновляем header с новым access token
      _setAuthHeader(newAccessToken);

      return newAccessToken;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        // Refresh token истек - разлогиниваемся
        await logout();
        throw Exception('Refresh token expired. Please login again.');
      }
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    // Удаляем auth header
    _removeAuthHeader();

    // Очищаем все сохраненные токены
    await storage.delete(key: 'access_token');
    await storage.delete(key: 'refresh_token');
  }

  @override
  Future<bool> isAuthenticated() async {
    final refreshToken = await storage.read(key: 'refresh_token');
    return refreshToken != null;
  }

  // Вспомогательные методы
  void _setAuthHeader(String token) {
    client.options.headers['Authorization'] = 'Bearer $token';
  }

  void _removeAuthHeader() {
    client.options.headers.remove('Authorization');
  }

  Future<void> _saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await storage.write(key: 'access_token', value: accessToken);
    await storage.write(key: 'refresh_token', value: refreshToken);
  }
}
