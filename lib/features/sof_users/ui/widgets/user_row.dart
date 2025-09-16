import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../data/models/sof_users_response.dart';
import '../../logic/cubit/sof_users_cubit.dart';
import 'user_avatar.dart';
import 'user_info.dart';
import 'user_location.dart';
import 'user_badges.dart';
import 'bookmark_button.dart';

class UserRow extends StatelessWidget {
  final SofUser? user;
  const UserRow({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final userId = user?.userId;
        if (userId != null && userId > 0) {
          context.pushNamed(
            Routes.userReputationScreen,
            arguments: {'userId': userId},
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(12.w),
        width: double.infinity,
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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserAvatar(profileImage: user?.profileImage),
                horizontalSpace(12),
                Expanded(
                  child: UserInfo(
                    displayName: user?.displayName,
                    reputation: user?.reputation,
                  ),
                ),
                BookmarkButton(userId: user?.userId ?? -1),
              ],
            ),
            verticalSpace(8),
            UserLocation(location: user?.location),
            verticalSpace(8),
            UserBadges(badgeCounts: user?.badgeCounts),
          ],
        ),
      ),
    );
  }
}
