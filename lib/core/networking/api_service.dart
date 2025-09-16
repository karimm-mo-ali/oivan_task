import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/sof_user_reputation/data/models/sof_user_reputation_response.dart';
import '../../features/sof_users/data/models/sof_users_response.dart';
import 'api_constants.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET(ApiConstants.getSofUsers)
  Future<SofUsersResponse> getSofUsers(
    @Query('site') String site,
    @Query('page') int page,
    @Query('pagesize') int pageSize,
  );

  @GET(ApiConstants.getSofUserReputation)
  Future<SofUserReputationResponse> getSofUserReputation(
    @Path('userId') int userId,
    @Query('site') String site,
    @Query('page') int page,
    @Query('pagesize') int pageSize,
  );
}
