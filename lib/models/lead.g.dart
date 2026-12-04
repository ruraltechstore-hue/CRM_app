// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lead.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Lead _$LeadFromJson(Map<String, dynamic> json) => _Lead(
  id: json['id'] as String,
  organizationId: json['organization_id'] as String?,
  fullName: json['full_name'] as String,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  companyName: json['company_name'] as String?,
  status: $enumDecode(
    _$LeadStatusEnumMap,
    json['status'],
    unknownValue: LeadStatus.newLead,
  ),
  priority: $enumDecode(
    _$LeadPriorityEnumMap,
    json['priority'],
    unknownValue: LeadPriority.medium,
  ),
  assignedTo: json['assigned_to'] as String?,
  teamId: json['team_id'] as String?,
  nextFollowUp: json['next_follow_up'] == null
      ? null
      : DateTime.parse(json['next_follow_up'] as String),
  notes: json['notes'] as String?,
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$LeadToJson(_Lead instance) => <String, dynamic>{
  'id': instance.id,
  'organization_id': instance.organizationId,
  'full_name': instance.fullName,
  'email': instance.email,
  'phone': instance.phone,
  'company_name': instance.companyName,
  'status': _$LeadStatusEnumMap[instance.status]!,
  'priority': _$LeadPriorityEnumMap[instance.priority]!,
  'assigned_to': instance.assignedTo,
  'team_id': instance.teamId,
  'next_follow_up': instance.nextFollowUp?.toIso8601String(),
  'notes': instance.notes,
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};

const _$LeadStatusEnumMap = {
  LeadStatus.newLead: 'new',
  LeadStatus.contacted: 'contacted',
  LeadStatus.interested: 'interested',
  LeadStatus.followUp: 'follow_up',
  LeadStatus.qualified: 'qualified',
  LeadStatus.converted: 'converted',
  LeadStatus.notInterested: 'not_interested',
  LeadStatus.notConnected: 'not_connected',
  LeadStatus.unreachable: 'unreachable',
  LeadStatus.invalid: 'invalid',
  LeadStatus.lost: 'lost',
  LeadStatus.onHold: 'on_hold',
};

const _$LeadPriorityEnumMap = {
  LeadPriority.low: 'low',
  LeadPriority.medium: 'medium',
  LeadPriority.high: 'high',
  LeadPriority.urgent: 'urgent',
};
