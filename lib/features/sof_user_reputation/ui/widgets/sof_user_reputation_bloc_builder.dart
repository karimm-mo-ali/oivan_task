import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../logic/cubit/sof_user_reputation_cubit.dart';
import '../../logic/cubit/sof_user_reputation_state.dart';
import 'sof_user_reputation_shimmer_loading.dart';
import 'sof_user_reputation_list_view.dart';

class SofUserReputationBlocBuilder extends StatelessWidget {
  final int userId;
  const SofUserReputationBlocBuilder({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SofUserReputationCubit, SofUserReputationState>(
      buildWhen:
          (previous, current) =>
              current is SofUserReputationLoading ||
              current is SofUserReputationSuccess ||
              current is SofUserReputationError,
      builder: (context, state) {
        return state.maybeWhen(
          sofUserReputationLoading: () {
            return const SofUserReputationShimmerLoading();
          },
          sofUserReputationSuccess: (sofUserReputationDataList) {
            final cubitState = context.watch<SofUserReputationCubit>().state;
            return SofUserReputationListView(
              sofUserReputationList: sofUserReputationDataList ?? [],
              currentState: cubitState,
            );
          },
          sofUserReputationError: (errorHandler) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  errorHandler.message ?? "",
                  style: TextStyle(fontSize: 16.sp, color: Colors.black),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    context
                        .read<SofUserReputationCubit>()
                        .getSofUserReputation(userId: userId, page: 1);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
