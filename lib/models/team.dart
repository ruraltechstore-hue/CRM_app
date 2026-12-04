import 'package:freezed_annotation/freezed_annotation.dart';

part 'team.freezed.dart';
part 'team.g.dart';

@freezed
abstract class Team with _$Team {
  const factory Team({
    required String id,
    @JsonKey(name: 'organization_id') required String organizationId,
    required String name,
    String? description,
    @JsonKey(name: 'cover_image_url') String? coverImageUrl,
    @JsonKey(name: 'manager_id') String? managerId,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);
}

@freezed
abstract class TeamMember with _$TeamMember {
  const factory TeamMember({
    required String id,
    @JsonKey(name: 'team_id') required String teamId,
    @JsonKey(name: 'profile_id') required String profileId,
    required String status,
    @JsonKey(name: 'joined_at') required DateTime joinedAt,
    @JsonKey(name: 'left_at') DateTime? leftAt,
  }) = _TeamMember;

  factory TeamMember.fromJson(Map<String, dynamic> json) => _$TeamMemberFromJson(json);
}
