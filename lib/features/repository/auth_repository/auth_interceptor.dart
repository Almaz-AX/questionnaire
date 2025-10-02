import 'package:dio/dio.dart';
import 'package:questionnaire/features/repository/auth_repository/auth_repository.dart';
import 'package:questionnaire/features/repository/auth_repository/simple_storage.dart';

class AuthInterceptor extends Interceptor {
  final AuthRepository authRepository;
  final StorageInterface storage;
  final Dio client;
  bool _isRefreshing = false;
  final List<String> _authPaths = ['auth/login/', 'auth/refresh/'];

  AuthInterceptor({
    required this.authRepository,
    required this.storage,
    required this.client,
  });

  @override
  Future<void>  onRequest(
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
   final statusCode = err.response?.statusCode;
    final path = err.requestOptions.path;

    // Проверяем, является ли путь auth-путем
    if(err.type == DioExceptionType.badResponse && statusCode == 401){
      final isAuthPath = _authPaths.any((authPath) => path.contains(authPath));
       if (!isAuthPath && !_isRefreshing) {
      _isRefreshing = true;

      try {
        // Обновляем токен
        await authRepository.refreshToken();
        _isRefreshing = false;

        // Повторяем оригинальный запрос с новым токеном
        final options = err.requestOptions;
        final newAccessToken = await storage.read(key: 'access_token');

        if (newAccessToken != null) {
          options.headers['Authorization'] = 'Bearer $newAccessToken';

          final response = await client.fetch(options);
          handler.resolve(response);
        } else {
          // Если токен не получен - разлогиниваемся
          await authRepository.logout();
          handler.next(err);
        }
      } catch (e) {
        _isRefreshing = false;

        // Если refresh token истек - разлогиниваемся
        if (e is DioException && e.response?.statusCode == 401) {
          await authRepository.logout();
        }

        // Пробрасываем ошибку дальше
        handler.next(err);
      }
    }

    // Обрабатываем только 401 ошибки НЕ для auth путей

    } else {
      // Для auth путей или других ошибок - просто пробрасываем
      handler.next(err);
    }
  }
  
}
