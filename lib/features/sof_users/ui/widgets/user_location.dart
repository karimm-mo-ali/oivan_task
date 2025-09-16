import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';

class UserLocation extends StatelessWidget {
  final String? location;

  const UserLocation({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    if (location == null || location!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        Icon(Icons.location_on_outlined, size: 14.sp, color: Colors.grey[600]),
        horizontalSpace(6),
        Expanded(
          child: Text(
            location!,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey[700]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
