import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';

class UserInfo extends StatelessWidget {
  final String? displayName;
  final int? reputation;

  const UserInfo({
    super.key,
    required this.displayName,
    required this.reputation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          displayName ?? '-',
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        verticalSpace(4),
        Row(
          children: [
            Icon(Icons.star, size: 14.sp, color: Colors.amber[700]),
            horizontalSpace(4),
            Text(
              '${reputation ?? 0}',
              style: TextStyle(
                fontSize: 13.sp,
                color: Colors.grey[800],
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ],
    );
  }
}
