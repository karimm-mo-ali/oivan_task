import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/cached_network_image.dart';

class UserAvatar extends StatelessWidget {
  final String? profileImage;
  final double radius;

  const UserAvatar({super.key, required this.profileImage, this.radius = 24});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius.r),
      child: CachedNetworkImageUrl(
        url: profileImage,
        width: radius * 2,
        height: radius * 2,
        radius: radius.r,
        fit: BoxFit.cover,
      ),
    );
  }
}
