import 'dart:async';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/shared_pref_helper.dart';
import '../../data/models/sof_users_response.dart';
import '../../data/repos/sof_users_repo.dart';
import 'sof_users_state.dart';

class SofUsersCubit extends Cubit<SofUsersState> {
  final SofUsersRepo _sofUsersRepo;
  SofUsersCubit(this._sofUsersRepo) : super(const SofUsersState.initial());

  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;
  List<SofUser>? sofUsers = [];
  final Set<int> _bookmarkedUserIds = <int>{};
  bool showOnlyBookmarked = false;

  static const String _bookmarksKey = 'bookmarked_user_ids';

  Future<void> initialize() async {
    await _loadBookmarks();
    getSofUsers();
  }


  void getSofUsers({
    int page = 1,
    int limit = 10,
    bool isLoadMore = false,
  }) async {
    if (isLoadMore && isLoadingMore) {
      return;
    }

    if (!isLoadMore) {
      if (page == 1) {
        resetPagination();
      }
      emit(const SofUsersState.sofUsersLoading());
    }

    if (isLoadMore) {
      isLoadingMore = true;
      emit(const SofUsersState.sofUsersLoadingMore());
    }

    final response = await _sofUsersRepo.getSofUsers(page: page, limit: limit);
    response.when(
      success: (sofUsersResponse) {
        final List<SofUser> fetched = sofUsersResponse.items ?? [];
        if (isLoadMore) {
          sofUsers = [...(sofUsers ?? []), ...fetched];
        } else {
          sofUsers = fetched;
        }
        hasMoreData = (sofUsersResponse.items?.length ?? 0) == limit;

        final List<SofUser?> visibleList =
            showOnlyBookmarked
                ? sofUsers!
                    .where(
                      (u) =>
                          u.userId != null &&
                          _bookmarkedUserIds.contains(u.userId!),
                    )
                    .toList()
                : List<SofUser?>.from(sofUsers!);

        emit(SofUsersState.sofUsersSuccess(visibleList));

        isLoadingMore = false;
      },
      failure: (apiErrorModel) {
        if (!isLoadMore) {
          emit(SofUsersState.sofUsersError(apiErrorModel));
        }
        isLoadingMore = false;
      },
    );
  }

  void loadMoreSofUsers() {
    if (showOnlyBookmarked) return;

    if (hasMoreData && !isLoadingMore) {
      currentPage++;
      getSofUsers(page: currentPage, isLoadMore: true);
    }
  }

  void resetPagination() {
    currentPage = 1;
    isLoadingMore = false;
    hasMoreData = true;
    sofUsers = [];
  }


  Future<void> _loadBookmarks() async {
    final String stored = await SharedPrefHelper.getString(_bookmarksKey);
    if (stored.isNotEmpty) {
      try {
        final List<dynamic> list = jsonDecode(stored) as List<dynamic>;
        _bookmarkedUserIds
          ..clear()
          ..addAll(list.whereType<int>());
      } catch (_) {
        // ignore malformed stored data
      }
    }
  }

  Future<void> _persistBookmarks() async {
    final String payload = jsonEncode(_bookmarkedUserIds.toList());
    await SharedPrefHelper.setString(_bookmarksKey, payload);
  }

  bool isBookmarked(int userId) => _bookmarkedUserIds.contains(userId);

  Future<void> toggleBookmark(int? userId) async {
    if (userId == null) return;
    if (_bookmarkedUserIds.contains(userId)) {
      _bookmarkedUserIds.remove(userId);
    } else {
      _bookmarkedUserIds.add(userId);
    }
    await _persistBookmarks();
    final List<SofUser?> visibleList =
        showOnlyBookmarked
            ? sofUsers!
                .where(
                  (u) =>
                      u.userId != null &&
                      _bookmarkedUserIds.contains(u.userId!),
                )
                .toList()
            : List<SofUser?>.from(sofUsers ?? []);
    emit(SofUsersState.sofUsersSuccess(visibleList));
  }

  void setShowOnlyBookmarked(bool value) {
    showOnlyBookmarked = value;
    final List<SofUser?> visibleList =
        showOnlyBookmarked
            ? sofUsers!
                .where(
                  (u) =>
                      u.userId != null &&
                      _bookmarkedUserIds.contains(u.userId!),
                )
                .toList()
            : List<SofUser?>.from(sofUsers ?? []);
    emit(SofUsersState.sofUsersSuccess(visibleList));
  }

}
