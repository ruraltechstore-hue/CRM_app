import 'package:freezed_annotation/freezed_annotation.dart';

part 'follow_up.freezed.dart';
part 'follow_up.g.dart';

enum FollowUpStatus {
  @JsonValue('pending') pending,
  @JsonValue('completed') completed,
  @JsonValue('cancelled') cancelled,
  @JsonValue('overdue') overdue,
}

@freezed
abstract class FollowUp with _$FollowUp {
  const factory FollowUp({
    required String id,
    @JsonKey(name: 'lead_id') required String leadId,
    @JsonKey(name: 'organization_id') required String organizationId,
    @JsonKey(name: 'assigned_to') required String assignedTo,
    @JsonKey(name: 'created_by') required String createdBy,
    @JsonKey(name: 'interaction_id') String? interactionId,
    @JsonKey(name: 'leads') Map<String, dynamic>? lead,
    required String title,
    String? notes,
    @JsonKey(name: 'due_at') required DateTime dueAt,
    required FollowUpStatus status,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'cancelled_at') DateTime? cancelledAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _FollowUp;

  factory FollowUp.fromJson(Map<String, dynamic> json) => _$FollowUpFromJson(json);
}
