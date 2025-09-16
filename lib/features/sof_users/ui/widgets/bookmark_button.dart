import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../logic/cubit/sof_users_cubit.dart';

class BookmarkButton extends StatelessWidget {
  final int userId;

  const BookmarkButton({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        final bool bookmarkedNow = context.read<SofUsersCubit>().isBookmarked(
          userId,
        );
        return Container(
          decoration: BoxDecoration(
            color: bookmarkedNow ? Colors.blue[50] : Colors.grey[50],
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: bookmarkedNow ? Colors.blue[200]! : Colors.grey[200]!,
              width: 1,
            ),
          ),
          child: IconButton(
            padding: EdgeInsets.all(8.w),
            constraints: const BoxConstraints(),
            icon: Icon(
              bookmarkedNow ? Icons.bookmark : Icons.bookmark_border,
              color: bookmarkedNow ? Colors.blue[600] : Colors.grey[600],
              size: 20.sp,
            ),
            onPressed: () async {
              await context.read<SofUsersCubit>().toggleBookmark(userId);
              setState(() {});
            },
          ),
        );
      },
    );
  }
}
