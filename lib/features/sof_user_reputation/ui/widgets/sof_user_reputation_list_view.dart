import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oivan_task/features/sof_user_reputation/ui/widgets/sof_user_reputation_bloc_builder.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/sof_user_reputation_response.dart';
import '../../logic/cubit/sof_user_reputation_cubit.dart';
import '../../logic/cubit/sof_user_reputation_state.dart';
import 'sof_user_reputation_shimmer_loading.dart';
import 'reputation_card.dart';

class SofUserReputationListView extends StatefulWidget {
  final List<SofUserReputationItem?> sofUserReputationList;
  final SofUserReputationState currentState;

  const SofUserReputationListView({
    super.key,
    required this.sofUserReputationList,
    required this.currentState,
  });

  @override
  State<SofUserReputationListView> createState() =>
      _SofUserReputationListViewState();
}

class _SofUserReputationListViewState extends State<SofUserReputationListView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<SofUserReputationCubit>().loadMoreSofUserReputation();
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
        widget.sofUserReputationList.isEmpty
            ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.trending_flat_rounded,
                    size: 64.sp,
                    color: Colors.grey.shade400,
                  ),
                  verticalSpace(16),
                  Text(
                    "No Reputation History",
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  verticalSpace(8),
                  Text(
                    "This user hasn't earned any reputation yet",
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
                final parent =
                    context
                        .findAncestorWidgetOfExactType<
                          SofUserReputationBlocBuilder
                        >();
                final int? userId = parent?.userId;
                if (userId != null && userId > 0) {
                  context.read<SofUserReputationCubit>().getSofUserReputation(
                    userId: userId,
                    page: 1,
                  );
                }
              },
              child: ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount:
                    widget.sofUserReputationList.length +
                    (widget.currentState is SofUserReputationLoadingMore
                        ? 1
                        : 0),
                itemBuilder: (context, index) {
                  if (index == widget.sofUserReputationList.length) {
                    return widget.currentState is SofUserReputationLoadingMore
                        ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: const SofUserReputationShimmerLoading(),
                        )
                        : const SizedBox.shrink();
                  }

                  return ReputationCard(
                    item: widget.sofUserReputationList[index],
                  );
                },
                separatorBuilder: (context, index) {
                  return verticalSpace(18);
                },
              ),
            );

    return listContent;
  }
}
