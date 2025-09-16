import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/widgets/shimmer_avatar.dart';
import '../../../../core/widgets/shimmer_text.dart';
import '../../../../core/widgets/shimmer_container.dart';

class SofUsersShimmerLoading extends StatelessWidget {
  const SofUsersShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 8,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              // First row: Avatar, Name, and Bookmark
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ShimmerAvatar(radius: 24),
                  horizontalSpace(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ShimmerText(width: double.infinity, height: 16),
                        verticalSpace(4),
                        const ShimmerText(width: 60, height: 13),
                      ],
                    ),
                  ),
                  const ShimmerContainer(
                    width: 36,
                    height: 36,
                    borderRadius: 8,
                  ),
                ],
              ),
              verticalSpace(8),
              // Second row: Location
              Row(
                children: [
                  const ShimmerContainer(
                    width: 14,
                    height: 14,
                    shape: BoxShape.circle,
                  ),
                  horizontalSpace(6),
                  const ShimmerText(width: 120, height: 12),
                ],
              ),
              verticalSpace(8),
              // Third row: Badges
              Row(
                children: [
                  const ShimmerContainer(
                    width: 10,
                    height: 10,
                    shape: BoxShape.circle,
                  ),
                  horizontalSpace(4),
                  const ShimmerText(width: 20, height: 12),
                  horizontalSpace(10),
                  const ShimmerContainer(
                    width: 10,
                    height: 10,
                    shape: BoxShape.circle,
                  ),
                  horizontalSpace(4),
                  const ShimmerText(width: 20, height: 12),
                  horizontalSpace(10),
                  const ShimmerContainer(
                    width: 10,
                    height: 10,
                    shape: BoxShape.circle,
                  ),
                  horizontalSpace(4),
                  const ShimmerText(width: 20, height: 12),
                ],
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return verticalSpace(18);
      },
    );
  }
}