import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/sof_users_response.dart';
import '../../logic/cubit/sof_users_cubit.dart';
import '../../logic/cubit/sof_users_state.dart';
import 'sof_users_shimmer_loading.dart';
import 'user_row.dart';

class SofUsersListView extends StatefulWidget {
  final List<SofUser?> sofUsersList;
  final SofUsersState currentState;
  final bool showOnlyBookmarked;

  const SofUsersListView({
    super.key,
    required this.sofUsersList,
    required this.currentState,
    required this.showOnlyBookmarked,
  });

  @override
  State<SofUsersListView> createState() => _SofUsersListViewState();
}

class _SofUsersListViewState extends State<SofUsersListView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!widget.showOnlyBookmarked &&
        _scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent) {
      context.read<SofUsersCubit>().loadMoreSofUsers();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listContent =
        widget.sofUsersList.isEmpty
            ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    widget.showOnlyBookmarked 
                        ? Icons.bookmark_border_rounded 
                        : Icons.people_outline_rounded,
                    size: 64.sp,
                    color: Colors.grey.shade400,
                  ),
                  verticalSpace(16),
                  Text(
                    widget.showOnlyBookmarked 
                        ? "No Bookmarked Users" 
                        : "No Sof Users Available",
                    style: TextStyle(
                      fontSize: 18.sp, 
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  verticalSpace(8),
                  Text(
                    widget.showOnlyBookmarked 
                        ? "Start bookmarking users to see them here" 
                        : "Unable to load users at the moment",
                    style: TextStyle(
                      fontSize: 14.sp, 
                      color: Colors.grey.shade500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
            : RefreshIndicator(
              onRefresh: () async {
                context.read<SofUsersCubit>().getSofUsers(page: 1);
              },
              child: ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount:
                    widget.sofUsersList.length +
                    (widget.currentState is SofUsersLoadingMore &&
                            !widget.showOnlyBookmarked
                        ? 1
                        : 0),
                itemBuilder: (context, index) {
                  if (index == widget.sofUsersList.length) {
                    return widget.currentState is SofUsersLoadingMore &&
                            !widget.showOnlyBookmarked
                        ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: const SofUsersShimmerLoading(),
                        )
                        : const SizedBox.shrink();
                  }

                  final SofUser? user = widget.sofUsersList[index];
                  return UserRow(user: user);
                },
                separatorBuilder: (context, index) {
                  return verticalSpace(18);
                },
              ),
            );

    return listContent;
  }
}
