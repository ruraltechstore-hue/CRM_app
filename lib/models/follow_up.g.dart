// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'follow_up.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FollowUp _$FollowUpFromJson(Map<String, dynamic> json) => _FollowUp(
  id: json['id'] as String,
  leadId: json['lead_id'] as String,
  organizationId: json['organization_id'] as String,
  assignedTo: json['assigned_to'] as String,
  createdBy: json['created_by'] as String,
  interactionId: json['interaction_id'] as String?,
  lead: json['leads'] as Map<String, dynamic>?,
  title: json['title'] as String,
  notes: json['notes'] as String?,
  dueAt: DateTime.parse(json['due_at'] as String),
  status: $enumDecode(_$FollowUpStatusEnumMap, json['status']),
  completedAt: json['completed_at'] == null
      ? null
      : DateTime.parse(json['completed_at'] as String),
  cancelledAt: json['cancelled_at'] == null
      ? null
      : DateTime.parse(json['cancelled_at'] as String),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
  updatedAt: json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$FollowUpToJson(_FollowUp instance) => <String, dynamic>{
  'id': instance.id,
  'lead_id': instance.leadId,
  'organization_id': instance.organizationId,
  'assigned_to': instance.assignedTo,
  'created_by': instance.createdBy,
  'interaction_id': instance.interactionId,
  'leads': instance.lead,
  'title': instance.title,
  'notes': instance.notes,
  'due_at': instance.dueAt.toIso8601String(),
  'status': _$FollowUpStatusEnumMap[instance.status]!,
  'completed_at': instance.completedAt?.toIso8601String(),
  'cancelled_at': instance.cancelledAt?.toIso8601String(),
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};

const _$FollowUpStatusEnumMap = {
  FollowUpStatus.pending: 'pending',
  FollowUpStatus.completed: 'completed',
  FollowUpStatus.cancelled: 'cancelled',
  FollowUpStatus.overdue: 'overdue',
};
