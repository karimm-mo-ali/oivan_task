import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../logic/cubit/sof_users_cubit.dart';
import '../../logic/cubit/sof_users_state.dart';
import 'sof_users_shimmer_loading.dart';
import 'sof_users_list_view.dart';

class SofUsersBlocBuilder extends StatelessWidget {
  const SofUsersBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SofUsersCubit, SofUsersState>(
      buildWhen:
          (previous, current) =>
              current is SofUsersLoading ||
              current is SofUsersSuccess ||
              current is SofUsersError,
      builder: (context, state) {
        return state.maybeWhen(
          sofUsersLoading: () {
            return const SofUsersShimmerLoading();
          },
          sofUsersSuccess: (sofUsersDataList) {
            final cubitState = context.watch<SofUsersCubit>().state;
            final cubit = context.read<SofUsersCubit>();
            return SofUsersListView(
              sofUsersList: sofUsersDataList ?? [],
              currentState: cubitState,
              showOnlyBookmarked: cubit.showOnlyBookmarked,
            );
          },
          sofUsersError: (errorHandler) => Center(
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
                    context.read<SofUsersCubit>().getSofUsers(page: 1);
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
