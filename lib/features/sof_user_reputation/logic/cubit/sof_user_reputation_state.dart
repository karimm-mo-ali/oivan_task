import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/networking/api_error_model.dart';
part 'sof_user_reputation_state.freezed.dart';

@freezed
class SofUserReputationState<T> with _$SofUserReputationState<T> {
  const factory SofUserReputationState.initial() = _Initial;

  const factory SofUserReputationState.sofUserReputationLoading() =
      SofUserReputationLoading;
  const factory SofUserReputationState.sofUserReputationLoadingMore() =
      SofUserReputationLoadingMore;
  const factory SofUserReputationState.sofUserReputationSuccess(T data) =
      SofUserReputationSuccess<T>;
  const factory SofUserReputationState.sofUserReputationError(
    ApiErrorModel apiErrorModel,
  ) = SofUserReputationError;
}
