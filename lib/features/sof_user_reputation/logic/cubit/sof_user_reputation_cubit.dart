import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/sof_user_reputation_response.dart';
import '../../data/repos/sof_user_reputation_repo.dart';
import 'sof_user_reputation_state.dart';

class SofUserReputationCubit extends Cubit<SofUserReputationState> {
  final SofUserReputationRepo _sofUserReputationRepo;
  SofUserReputationCubit(this._sofUserReputationRepo)
    : super(const SofUserReputationState.initial());

  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;
  List<SofUserReputationItem>? sofUserReputationItems = [];
  int? _userId;

  void getSofUserReputation({
    required int userId,
    int page = 1,
    int limit = 30,
    bool isLoadMore = false,
  }) async {
    _userId = userId;
    if (isLoadMore && isLoadingMore) {
      return;
    }

    if (!isLoadMore) {
      if (page == 1) {
        resetPagination();
      }
      emit(const SofUserReputationState.sofUserReputationLoading());
    }

    if (isLoadMore) {
      isLoadingMore = true;
      emit(const SofUserReputationState.sofUserReputationLoadingMore());
    }

    final response = await _sofUserReputationRepo.getSofUserReputation(
      userId: _userId!,
      page: page,
      limit: limit,
    );
    response.when(
      success: (sofUserReputationResponse) {
        final List<SofUserReputationItem> fetched =
            sofUserReputationResponse.items ?? [];
        if (isLoadMore) {
          sofUserReputationItems = [
            ...(sofUserReputationItems ?? []),
            ...fetched,
          ];
        } else {
          sofUserReputationItems = fetched;
        }
        hasMoreData = (sofUserReputationResponse.items?.length ?? 0) == limit;

        emit(
          SofUserReputationState.sofUserReputationSuccess(
            List<SofUserReputationItem?>.from(sofUserReputationItems!),
          ),
        );

        isLoadingMore = false;
      },
      failure: (apiErrorModel) {
        if (!isLoadMore) {
          emit(SofUserReputationState.sofUserReputationError(apiErrorModel));
        }
        isLoadingMore = false;
      },
    );
  }

  void loadMoreSofUserReputation() {
    if (hasMoreData && !isLoadingMore) {
      currentPage++;
      getSofUserReputation(
        userId: _userId!,
        page: currentPage,
        isLoadMore: true,
      );
    }
  }

  void resetPagination() {
    currentPage = 1;
    isLoadingMore = false;
    hasMoreData = true;
    sofUserReputationItems = [];
  }


}
