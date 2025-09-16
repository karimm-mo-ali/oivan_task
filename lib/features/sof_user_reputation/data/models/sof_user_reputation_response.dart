import 'package:json_annotation/json_annotation.dart';
part 'sof_user_reputation_response.g.dart';

@JsonSerializable()
class SofUserReputationResponse {
  List<SofUserReputationItem>? items;
  @JsonKey(name: 'has_more')
  bool? hasMore;
  @JsonKey(name: 'quota_max')
  int? quotaMax;
  @JsonKey(name: 'quota_remaining')
  int? quotaRemaining;

  SofUserReputationResponse({
    this.items,
    this.hasMore,
    this.quotaMax,
    this.quotaRemaining,
  });

  factory SofUserReputationResponse.fromJson(Map<String, dynamic> json) =>
      _$SofUserReputationResponseFromJson(json);
}

@JsonSerializable()
class SofUserReputationItem {
  @JsonKey(name: 'reputation_history_type')
  String? reputationHistoryType;
  @JsonKey(name: 'reputation_change')
  int? reputationChange;
  @JsonKey(name: 'post_id')
  int? postId;
  @JsonKey(name: 'creation_date')
  int? creationDate;
  @JsonKey(name: 'user_id')
  int? userId;

  SofUserReputationItem({
    this.reputationHistoryType,
    this.reputationChange,
    this.postId,
    this.creationDate,
    this.userId,
  });

  factory SofUserReputationItem.fromJson(Map<String, dynamic> json) =>
      _$SofUserReputationItemFromJson(json);
}
