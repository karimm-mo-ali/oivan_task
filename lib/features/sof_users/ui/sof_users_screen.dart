import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/helpers/spacing.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/cubit/sof_users_cubit.dart';
import '../logic/cubit/sof_users_state.dart';
import 'widgets/sof_users_bloc_builder.dart';

class SofUsersScreen extends StatelessWidget {
  const SofUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 56,
        backgroundColor: Colors.white,
        title: BlocBuilder<SofUsersCubit, SofUsersState>(
          builder: (context, state) {
            final bool onlyBookmarked =
                context.read<SofUsersCubit>().showOnlyBookmarked;
            return FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                onlyBookmarked ? 'Bookmarked Users' : 'StackOverflow Users',
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w700,
                  fontSize: 18.sp,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          },
        ),
        centerTitle: true,
        actions: [
          BlocBuilder<SofUsersCubit, SofUsersState>(
            builder: (context, state) {
              final bool onlyBookmarked =
                  context.read<SofUsersCubit>().showOnlyBookmarked;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color:
                        onlyBookmarked
                            ? Colors.blue.withOpacity(0.1)
                            : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color:
                          onlyBookmarked
                              ? Colors.blue.withOpacity(0.3)
                              : Colors.grey.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12.r),
                      onTap:
                          () => context
                              .read<SofUsersCubit>()
                              .setShowOnlyBookmarked(!onlyBookmarked),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: Icon(
                                onlyBookmarked
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                key: ValueKey(onlyBookmarked),
                                color:
                                    onlyBookmarked
                                        ? Colors.blue.shade600
                                        : Colors.grey.shade600,
                                size: 20.sp,
                              ),
                            ),
                            horizontalSpace(6),
                            AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 300),
                              style: TextStyle(
                                color:
                                    onlyBookmarked
                                        ? Colors.blue.shade600
                                        : Colors.grey.shade600,
                                fontWeight:
                                    onlyBookmarked
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                fontSize: 13.sp,
                              ),
                              child: Text(
                                onlyBookmarked ? 'Bookmarked' : 'All Users',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 26.w),
          child: const Column(
            children: [Expanded(child: SofUsersBlocBuilder())],
          ),
        ),
      ),
    );
  }
}
