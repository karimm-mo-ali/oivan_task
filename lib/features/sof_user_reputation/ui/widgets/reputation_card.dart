import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/sof_user_reputation_response.dart';
import 'reputation_row.dart';

class ReputationCard extends StatelessWidget {
  final SofUserReputationItem? item;

  const ReputationCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.withOpacity(0.12)),
      ),
      child: ReputationRow(item: item),
    );
  }
}
