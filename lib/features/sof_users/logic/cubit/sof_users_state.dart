import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/networking/api_error_model.dart';
part 'sof_users_state.freezed.dart';

@freezed
class SofUsersState<T> with _$SofUsersState<T> {
  const factory SofUsersState.initial() = _Initial;

  const factory SofUsersState.sofUsersLoading() = SofUsersLoading;
  const factory SofUsersState.sofUsersLoadingMore() = SofUsersLoadingMore;
  const factory SofUsersState.sofUsersSuccess(T data) = SofUsersSuccess<T>;
  const factory SofUsersState.sofUsersError(ApiErrorModel apiErrorModel) =
      SofUsersError;
}
