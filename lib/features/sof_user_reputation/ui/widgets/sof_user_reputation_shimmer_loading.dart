import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/helpers/spacing.dart';
import '../../../../../core/widgets/shimmer_text.dart';
import '../../../../../core/widgets/shimmer_container.dart';

class SofUserReputationShimmerLoading extends StatelessWidget {
  const SofUserReputationShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 10,
      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.all(14.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.withOpacity(0.12)),
          ),
          child: Row(
            children: [
              const ShimmerContainer(width: 60, height: 12, borderRadius: 20),
              horizontalSpace(12),
              const ShimmerText(width: 40, height: 16),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const ShimmerText(width: 50, height: 12),
                  verticalSpace(4),
                  const ShimmerText(width: 80, height: 11),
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
