import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/sof_users_response.dart';

class SofUsersRepo {
  final ApiService _apiService;

  SofUsersRepo(this._apiService);

  Future<ApiResult<SofUsersResponse>> getSofUsers({
    required int page,
    required int limit,
  }) async {
    try {
      final response = await _apiService.getSofUsers(
        "stackoverflow",
        page,
        limit,
      );
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
