import 'package:dio/dio.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/auth_repository/simple_storage.dart';

class AuthInterceptor extends Interceptor {
  final AuthRepository authRepository;
  final StorageInterface storage;
  final Dio client;
  bool _isRefreshing = false;

  AuthInterceptor({
    required this.authRepository,
    required this.storage,
    required this.client,
  });

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Добавляем access token к каждому запросу
    final accessToken = await storage.read(key: 'access_token');
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
  // final sc = err.response?.statusCode;
  // final path = err.requestOptions.path;

  // // Рефреш только для 401 и не для /auth/login|/auth/refresh
  // final isAuthPath = path.contains('/auth/login') || path.contains('/auth/refresh');

  // if (sc == 401 && !isAuthPath /* && !_isRefreshing ... */) {
  //   // refresh flow...
  //   // после успешного рефреша — повторить исходный запрос
  //   return; // важно не падать дальше, если сам всё обработал
  // }

  // // Для 400 и прочих — просто пробрасываем дальше
  // handler.next(err);

    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;

      try {
        // Обновляем оба токена
        await authRepository.refreshToken();
        _isRefreshing = false;

        // Повторяем оригинальный запрос
        final options = err.requestOptions;
        final newAccessToken = await storage.read(key: 'access_token');
        options.headers['Authorization'] = 'Bearer $newAccessToken';

        final response = await client.request(
          options.path,
          data: options.data,
          queryParameters: options.queryParameters,
          options: Options(method: options.method, headers: options.headers),
        );
        handler.resolve(response);
      } catch (e) {
        _isRefreshing = false;
        // Если не удалось обновить (refresh token истек) - разлогиниваемся
        if (e is DioException && e.response?.statusCode == 401) {
          await authRepository.logout();
        }
        handler.next(err);
      }
    } else {
      handler.next(err);
    }
  }

}
