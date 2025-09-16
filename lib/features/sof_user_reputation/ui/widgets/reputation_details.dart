import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';

class ReputationDetails extends StatelessWidget {
  final int postId;
  final String createdStr;

  const ReputationDetails({
    super.key,
    required this.postId,
    required this.createdStr,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'Post #$postId',
          style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
        ),
        verticalSpace(4),
        Text(
          createdStr,
          style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
