import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/sof_users_response.dart';

class UserBadges extends StatelessWidget {
  final SofBadgeCounts? badgeCounts;

  const UserBadges({super.key, required this.badgeCounts});

  @override
  Widget build(BuildContext context) {
    if (badgeCounts == null) return const SizedBox.shrink();

    return Wrap(
      spacing: 10.w,
      crossAxisAlignment: WrapCrossAlignment.end,
      runSpacing: 0.h,
      children: [
        _BadgeItem(
          color: const Color(0xFFC9B037),
          count: badgeCounts!.gold ?? 0,
        ),
        _BadgeItem(
          color: const Color(0xFFA7A7AD),
          count: badgeCounts!.silver ?? 0,
        ),
        _BadgeItem(
          color: const Color(0xFFAD8A56),
          count: badgeCounts!.bronze ?? 0,
        ),
      ],
    );
  }
}

class _BadgeItem extends StatelessWidget {
  final Color color;
  final int count;

  const _BadgeItem({required this.color, required this.count});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _badgeDot(color: color),
        horizontalSpace(4),
        Text('$count', style: TextStyle(fontSize: 12.sp)),
      ],
    );
  }

  Widget _badgeDot({required Color color}) {
    return Container(
      width: 10.w,
      height: 10.w,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
