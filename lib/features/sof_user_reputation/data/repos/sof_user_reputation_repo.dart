import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../models/sof_user_reputation_response.dart';

class SofUserReputationRepo {
  final ApiService _apiService;

  SofUserReputationRepo(this._apiService);

  Future<ApiResult<SofUserReputationResponse>> getSofUserReputation({
    required int userId,
    required int page,
    required int limit,
  }) async {
    try {
      final response = await _apiService.getSofUserReputation(
        userId,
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
