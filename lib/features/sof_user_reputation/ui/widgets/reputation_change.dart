import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';

class ReputationChange extends StatelessWidget {
  final int change;
  final Color changeColor;

  const ReputationChange({
    super.key,
    required this.change,
    required this.changeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          change >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
          size: 16.sp,
          color: changeColor,
        ),
        horizontalSpace(4),
        Text(
          change.toString(),
          style: TextStyle(color: changeColor, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
