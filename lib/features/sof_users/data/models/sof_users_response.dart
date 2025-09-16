import 'package:json_annotation/json_annotation.dart';
part 'sof_users_response.g.dart';

@JsonSerializable()
class SofUsersResponse {
  List<SofUser>? items;
  @JsonKey(name: 'has_more')
  bool? hasMore;
  @JsonKey(name: 'quota_max')
  int? quotaMax;
  @JsonKey(name: 'quota_remaining')
  int? quotaRemaining;

  SofUsersResponse({
    this.items,
    this.hasMore,
    this.quotaMax,
    this.quotaRemaining,
  });

  factory SofUsersResponse.fromJson(Map<String, dynamic> json) =>
      _$SofUsersResponseFromJson(json);
}

@JsonSerializable()
class SofUser {
  @JsonKey(name: 'badge_counts')
  SofBadgeCounts? badgeCounts;
  @JsonKey(name: 'account_id')
  int? accountId;
  @JsonKey(name: 'is_employee')
  bool? isEmployee;
  @JsonKey(name: 'last_modified_date')
  int? lastModifiedDate;
  @JsonKey(name: 'last_access_date')
  int? lastAccessDate;
  @JsonKey(name: 'reputation_change_year')
  int? reputationChangeYear;
  @JsonKey(name: 'reputation_change_quarter')
  int? reputationChangeQuarter;
  @JsonKey(name: 'reputation_change_month')
  int? reputationChangeMonth;
  @JsonKey(name: 'reputation_change_week')
  int? reputationChangeWeek;
  @JsonKey(name: 'reputation_change_day')
  int? reputationChangeDay;
  int? reputation;
  @JsonKey(name: 'creation_date')
  int? creationDate;
  @JsonKey(name: 'user_type')
  String? userType;
  @JsonKey(name: 'user_id')
  int? userId;
  @JsonKey(name: 'accept_rate')
  int? acceptRate;
  String? location;
  @JsonKey(name: 'website_url')
  String? websiteUrl;
  String? link;
  @JsonKey(name: 'profile_image')
  String? profileImage;
  @JsonKey(name: 'display_name')
  String? displayName;

  SofUser({
    this.badgeCounts,
    this.accountId,
    this.isEmployee,
    this.lastModifiedDate,
    this.lastAccessDate,
    this.reputationChangeYear,
    this.reputationChangeQuarter,
    this.reputationChangeMonth,
    this.reputationChangeWeek,
    this.reputationChangeDay,
    this.reputation,
    this.creationDate,
    this.userType,
    this.userId,
    this.acceptRate,
    this.location,
    this.websiteUrl,
    this.link,
    this.profileImage,
    this.displayName,
  });

  factory SofUser.fromJson(Map<String, dynamic> json) =>
      _$SofUserFromJson(json);
}

@JsonSerializable()
class SofBadgeCounts {
  int? bronze;
  int? silver;
  int? gold;

  SofBadgeCounts({this.bronze, this.silver, this.gold});

  factory SofBadgeCounts.fromJson(Map<String, dynamic> json) =>
      _$SofBadgeCountsFromJson(json);
}
