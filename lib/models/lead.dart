import 'package:freezed_annotation/freezed_annotation.dart';

part 'lead.freezed.dart';
part 'lead.g.dart';

enum LeadStatus {
  @JsonValue('new') newLead,
  @JsonValue('contacted') contacted,
  @JsonValue('interested') interested,
  @JsonValue('follow_up') followUp,
  @JsonValue('qualified') qualified,
  @JsonValue('converted') converted,
  @JsonValue('not_interested') notInterested,
  @JsonValue('not_connected') notConnected,
  @JsonValue('unreachable') unreachable,
  @JsonValue('invalid') invalid,
  @JsonValue('lost') lost,
  @JsonValue('on_hold') onHold,
}

enum LeadPriority {
  @JsonValue('low') low,
  @JsonValue('medium') medium,
  @JsonValue('high') high,
  @JsonValue('urgent') urgent,
}

@freezed
abstract class Lead with _$Lead {
  const factory Lead({
    required String id,
    @JsonKey(name: 'organization_id') String? organizationId,
    @JsonKey(name: 'full_name') required String fullName,
    String? email,
    String? phone,
    @JsonKey(name: 'company_name') String? companyName,
    @JsonKey(unknownEnumValue: LeadStatus.newLead) required LeadStatus status,
    @JsonKey(unknownEnumValue: LeadPriority.medium) required LeadPriority priority,
    @JsonKey(name: 'assigned_to') String? assignedTo,
    @JsonKey(name: 'team_id') String? teamId,
    @JsonKey(name: 'next_follow_up') DateTime? nextFollowUp,
    String? notes,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Lead;

  factory Lead.fromJson(Map<String, dynamic> json) => _$LeadFromJson(json);
}
