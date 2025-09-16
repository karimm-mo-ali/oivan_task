import 'package:flutter/material.dart';
import '../../../../core/helpers/spacing.dart';
import '../../data/models/sof_user_reputation_response.dart';
import 'reputation_change.dart';
import 'reputation_details.dart';
import 'reputation_type_chip.dart';

class ReputationRow extends StatelessWidget {
  final SofUserReputationItem? item;

  const ReputationRow({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    if (item == null) return const SizedBox.shrink();
    
    final change = item!.reputationChange ?? 0;
    final changeColor = change >= 0 ? Colors.green : Colors.red;
    
    final createdAt = item!.creationDate;
    final created = createdAt != null 
        ? DateTime.fromMillisecondsSinceEpoch(createdAt * 1000)
        : DateTime.now();
    final createdStr = '${created.year}-${created.month.toString().padLeft(2, '0')}-${created.day.toString().padLeft(2, '0')} ${created.hour.toString().padLeft(2, '0')}:${created.minute.toString().padLeft(2, '0')}';
    return Row(
      children: [
        ReputationTypeChip(type: item!.reputationHistoryType ?? '-'),
        horizontalSpace(12),
        ReputationChange(change: change, changeColor: changeColor),
        const Spacer(),
        ReputationDetails(postId: item!.postId ?? 0, createdStr: createdStr),
      ],
    );
  }
}
