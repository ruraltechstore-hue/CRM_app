// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_up.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FollowUp {

 String get id;@JsonKey(name: 'lead_id') String get leadId;@JsonKey(name: 'organization_id') String get organizationId;@JsonKey(name: 'assigned_to') String get assignedTo;@JsonKey(name: 'created_by') String get createdBy;@JsonKey(name: 'interaction_id') String? get interactionId;@JsonKey(name: 'leads') Map<String, dynamic>? get lead; String get title; String? get notes;@JsonKey(name: 'due_at') DateTime get dueAt; FollowUpStatus get status;@JsonKey(name: 'completed_at') DateTime? get completedAt;@JsonKey(name: 'cancelled_at') DateTime? get cancelledAt;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowUpCopyWith<FollowUp> get copyWith => _$FollowUpCopyWithImpl<FollowUp>(this as FollowUp, _$identity);

  /// Serializes this FollowUp to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowUp&&(identical(other.id, id) || other.id == id)&&(identical(other.leadId, leadId) || other.leadId == leadId)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.interactionId, interactionId) || other.interactionId == interactionId)&&const DeepCollectionEquality().equals(other.lead, lead)&&(identical(other.title, title) || other.title == title)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,leadId,organizationId,assignedTo,createdBy,interactionId,const DeepCollectionEquality().hash(lead),title,notes,dueAt,status,completedAt,cancelledAt,createdAt,updatedAt);

@override
String toString() {
  return 'FollowUp(id: $id, leadId: $leadId, organizationId: $organizationId, assignedTo: $assignedTo, createdBy: $createdBy, interactionId: $interactionId, lead: $lead, title: $title, notes: $notes, dueAt: $dueAt, status: $status, completedAt: $completedAt, cancelledAt: $cancelledAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $FollowUpCopyWith<$Res>  {
  factory $FollowUpCopyWith(FollowUp value, $Res Function(FollowUp) _then) = _$FollowUpCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'lead_id') String leadId,@JsonKey(name: 'organization_id') String organizationId,@JsonKey(name: 'assigned_to') String assignedTo,@JsonKey(name: 'created_by') String createdBy,@JsonKey(name: 'interaction_id') String? interactionId,@JsonKey(name: 'leads') Map<String, dynamic>? lead, String title, String? notes,@JsonKey(name: 'due_at') DateTime dueAt, FollowUpStatus status,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'cancelled_at') DateTime? cancelledAt,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$FollowUpCopyWithImpl<$Res>
    implements $FollowUpCopyWith<$Res> {
  _$FollowUpCopyWithImpl(this._self, this._then);

  final FollowUp _self;
  final $Res Function(FollowUp) _then;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? leadId = null,Object? organizationId = null,Object? assignedTo = null,Object? createdBy = null,Object? interactionId = freezed,Object? lead = freezed,Object? title = null,Object? notes = freezed,Object? dueAt = null,Object? status = null,Object? completedAt = freezed,Object? cancelledAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(FollowUp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leadId: null == leadId ? _self.leadId : leadId // ignore: cast_nullable_to_non_nullable
as String,organizationId: null == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,interactionId: freezed == interactionId ? _self.interactionId : interactionId // ignore: cast_nullable_to_non_nullable
as String?,lead: freezed == lead ? _self.lead : lead // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FollowUpStatus,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowUp].
extension FollowUpPatterns on FollowUp {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FollowUp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FollowUp value)  $default,){
final _that = this;
switch (_that) {
case _FollowUp():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FollowUp value)?  $default,){
final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lead_id')  String leadId, @JsonKey(name: 'organization_id')  String organizationId, @JsonKey(name: 'assigned_to')  String assignedTo, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'interaction_id')  String? interactionId, @JsonKey(name: 'leads')  Map<String, dynamic>? lead,  String title,  String? notes, @JsonKey(name: 'due_at')  DateTime dueAt,  FollowUpStatus status, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that.id,_that.leadId,_that.organizationId,_that.assignedTo,_that.createdBy,_that.interactionId,_that.lead,_that.title,_that.notes,_that.dueAt,_that.status,_that.completedAt,_that.cancelledAt,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'lead_id')  String leadId, @JsonKey(name: 'organization_id')  String organizationId, @JsonKey(name: 'assigned_to')  String assignedTo, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'interaction_id')  String? interactionId, @JsonKey(name: 'leads')  Map<String, dynamic>? lead,  String title,  String? notes, @JsonKey(name: 'due_at')  DateTime dueAt,  FollowUpStatus status, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _FollowUp():
return $default(_that.id,_that.leadId,_that.organizationId,_that.assignedTo,_that.createdBy,_that.interactionId,_that.lead,_that.title,_that.notes,_that.dueAt,_that.status,_that.completedAt,_that.cancelledAt,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'lead_id')  String leadId, @JsonKey(name: 'organization_id')  String organizationId, @JsonKey(name: 'assigned_to')  String assignedTo, @JsonKey(name: 'created_by')  String createdBy, @JsonKey(name: 'interaction_id')  String? interactionId, @JsonKey(name: 'leads')  Map<String, dynamic>? lead,  String title,  String? notes, @JsonKey(name: 'due_at')  DateTime dueAt,  FollowUpStatus status, @JsonKey(name: 'completed_at')  DateTime? completedAt, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _FollowUp() when $default != null:
return $default(_that.id,_that.leadId,_that.organizationId,_that.assignedTo,_that.createdBy,_that.interactionId,_that.lead,_that.title,_that.notes,_that.dueAt,_that.status,_that.completedAt,_that.cancelledAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FollowUp implements FollowUp {
  const _FollowUp({required this.id, @JsonKey(name: 'lead_id') required this.leadId, @JsonKey(name: 'organization_id') required this.organizationId, @JsonKey(name: 'assigned_to') required this.assignedTo, @JsonKey(name: 'created_by') required this.createdBy, @JsonKey(name: 'interaction_id') this.interactionId, @JsonKey(name: 'leads')  Map<String, dynamic>? lead, required this.title, this.notes, @JsonKey(name: 'due_at') required this.dueAt, required this.status, @JsonKey(name: 'completed_at') this.completedAt, @JsonKey(name: 'cancelled_at') this.cancelledAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _lead = lead;
  factory _FollowUp.fromJson(Map<String, dynamic> json) => _$FollowUpFromJson(json);

@override final  String id;
@override@JsonKey(name: 'lead_id') final  String leadId;
@override@JsonKey(name: 'organization_id') final  String organizationId;
@override@JsonKey(name: 'assigned_to') final  String assignedTo;
@override@JsonKey(name: 'created_by') final  String createdBy;
@override@JsonKey(name: 'interaction_id') final  String? interactionId;
 final  Map<String, dynamic>? _lead;
@override@JsonKey(name: 'leads') Map<String, dynamic>? get lead {
  final value = _lead;
  if (value == null) return null;
  if (_lead is EqualUnmodifiableMapView) return _lead;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String title;
@override final  String? notes;
@override@JsonKey(name: 'due_at') final  DateTime dueAt;
@override final  FollowUpStatus status;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;
@override@JsonKey(name: 'cancelled_at') final  DateTime? cancelledAt;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowUpCopyWith<_FollowUp> get copyWith => __$FollowUpCopyWithImpl<_FollowUp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FollowUpToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowUp&&(identical(other.id, id) || other.id == id)&&(identical(other.leadId, leadId) || other.leadId == leadId)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.interactionId, interactionId) || other.interactionId == interactionId)&&const DeepCollectionEquality().equals(other._lead, _lead)&&(identical(other.title, title) || other.title == title)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,leadId,organizationId,assignedTo,createdBy,interactionId,const DeepCollectionEquality().hash(_lead),title,notes,dueAt,status,completedAt,cancelledAt,createdAt,updatedAt);

@override
String toString() {
  return 'FollowUp(id: $id, leadId: $leadId, organizationId: $organizationId, assignedTo: $assignedTo, createdBy: $createdBy, interactionId: $interactionId, lead: $lead, title: $title, notes: $notes, dueAt: $dueAt, status: $status, completedAt: $completedAt, cancelledAt: $cancelledAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$FollowUpCopyWith<$Res> implements $FollowUpCopyWith<$Res> {
  factory _$FollowUpCopyWith(_FollowUp value, $Res Function(_FollowUp) _then) = __$FollowUpCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'lead_id') String leadId,@JsonKey(name: 'organization_id') String organizationId,@JsonKey(name: 'assigned_to') String assignedTo,@JsonKey(name: 'created_by') String createdBy,@JsonKey(name: 'interaction_id') String? interactionId,@JsonKey(name: 'leads') Map<String, dynamic>? lead, String title, String? notes,@JsonKey(name: 'due_at') DateTime dueAt, FollowUpStatus status,@JsonKey(name: 'completed_at') DateTime? completedAt,@JsonKey(name: 'cancelled_at') DateTime? cancelledAt,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$FollowUpCopyWithImpl<$Res>
    implements _$FollowUpCopyWith<$Res> {
  __$FollowUpCopyWithImpl(this._self, this._then);

  final _FollowUp _self;
  final $Res Function(_FollowUp) _then;

/// Create a copy of FollowUp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? leadId = null,Object? organizationId = null,Object? assignedTo = null,Object? createdBy = null,Object? interactionId = freezed,Object? lead = freezed,Object? title = null,Object? notes = freezed,Object? dueAt = null,Object? status = null,Object? completedAt = freezed,Object? cancelledAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_FollowUp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,leadId: null == leadId ? _self.leadId : leadId // ignore: cast_nullable_to_non_nullable
as String,organizationId: null == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String,assignedTo: null == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,interactionId: freezed == interactionId ? _self.interactionId : interactionId // ignore: cast_nullable_to_non_nullable
as String?,lead: freezed == lead ? _self._lead : lead // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FollowUpStatus,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
