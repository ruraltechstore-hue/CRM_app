// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lead.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Lead {

 String get id;@JsonKey(name: 'organization_id') String? get organizationId;@JsonKey(name: 'full_name') String get fullName; String? get email; String? get phone;@JsonKey(name: 'company_name') String? get companyName;@JsonKey(unknownEnumValue: LeadStatus.newLead) LeadStatus get status;@JsonKey(unknownEnumValue: LeadPriority.medium) LeadPriority get priority;@JsonKey(name: 'assigned_to') String? get assignedTo;@JsonKey(name: 'team_id') String? get teamId;@JsonKey(name: 'next_follow_up') DateTime? get nextFollowUp; String? get notes;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of Lead
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeadCopyWith<Lead> get copyWith => _$LeadCopyWithImpl<Lead>(this as Lead, _$identity);

  /// Serializes this Lead to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lead&&(identical(other.id, id) || other.id == id)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.nextFollowUp, nextFollowUp) || other.nextFollowUp == nextFollowUp)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,organizationId,fullName,email,phone,companyName,status,priority,assignedTo,teamId,nextFollowUp,notes,createdAt,updatedAt);

@override
String toString() {
  return 'Lead(id: $id, organizationId: $organizationId, fullName: $fullName, email: $email, phone: $phone, companyName: $companyName, status: $status, priority: $priority, assignedTo: $assignedTo, teamId: $teamId, nextFollowUp: $nextFollowUp, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LeadCopyWith<$Res>  {
  factory $LeadCopyWith(Lead value, $Res Function(Lead) _then) = _$LeadCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'organization_id') String? organizationId,@JsonKey(name: 'full_name') String fullName, String? email, String? phone,@JsonKey(name: 'company_name') String? companyName,@JsonKey(unknownEnumValue: LeadStatus.newLead) LeadStatus status,@JsonKey(unknownEnumValue: LeadPriority.medium) LeadPriority priority,@JsonKey(name: 'assigned_to') String? assignedTo,@JsonKey(name: 'team_id') String? teamId,@JsonKey(name: 'next_follow_up') DateTime? nextFollowUp, String? notes,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$LeadCopyWithImpl<$Res>
    implements $LeadCopyWith<$Res> {
  _$LeadCopyWithImpl(this._self, this._then);

  final Lead _self;
  final $Res Function(Lead) _then;

/// Create a copy of Lead
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? organizationId = freezed,Object? fullName = null,Object? email = freezed,Object? phone = freezed,Object? companyName = freezed,Object? status = null,Object? priority = null,Object? assignedTo = freezed,Object? teamId = freezed,Object? nextFollowUp = freezed,Object? notes = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(Lead(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeadStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as LeadPriority,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,nextFollowUp: freezed == nextFollowUp ? _self.nextFollowUp : nextFollowUp // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Lead].
extension LeadPatterns on Lead {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lead value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lead() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lead value)  $default,){
final _that = this;
switch (_that) {
case _Lead():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lead value)?  $default,){
final _that = this;
switch (_that) {
case _Lead() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'organization_id')  String? organizationId, @JsonKey(name: 'full_name')  String fullName,  String? email,  String? phone, @JsonKey(name: 'company_name')  String? companyName, @JsonKey(unknownEnumValue: LeadStatus.newLead)  LeadStatus status, @JsonKey(unknownEnumValue: LeadPriority.medium)  LeadPriority priority, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'next_follow_up')  DateTime? nextFollowUp,  String? notes, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lead() when $default != null:
return $default(_that.id,_that.organizationId,_that.fullName,_that.email,_that.phone,_that.companyName,_that.status,_that.priority,_that.assignedTo,_that.teamId,_that.nextFollowUp,_that.notes,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'organization_id')  String? organizationId, @JsonKey(name: 'full_name')  String fullName,  String? email,  String? phone, @JsonKey(name: 'company_name')  String? companyName, @JsonKey(unknownEnumValue: LeadStatus.newLead)  LeadStatus status, @JsonKey(unknownEnumValue: LeadPriority.medium)  LeadPriority priority, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'next_follow_up')  DateTime? nextFollowUp,  String? notes, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Lead():
return $default(_that.id,_that.organizationId,_that.fullName,_that.email,_that.phone,_that.companyName,_that.status,_that.priority,_that.assignedTo,_that.teamId,_that.nextFollowUp,_that.notes,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'organization_id')  String? organizationId, @JsonKey(name: 'full_name')  String fullName,  String? email,  String? phone, @JsonKey(name: 'company_name')  String? companyName, @JsonKey(unknownEnumValue: LeadStatus.newLead)  LeadStatus status, @JsonKey(unknownEnumValue: LeadPriority.medium)  LeadPriority priority, @JsonKey(name: 'assigned_to')  String? assignedTo, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'next_follow_up')  DateTime? nextFollowUp,  String? notes, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Lead() when $default != null:
return $default(_that.id,_that.organizationId,_that.fullName,_that.email,_that.phone,_that.companyName,_that.status,_that.priority,_that.assignedTo,_that.teamId,_that.nextFollowUp,_that.notes,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Lead implements Lead {
  const _Lead({required this.id, @JsonKey(name: 'organization_id') this.organizationId, @JsonKey(name: 'full_name') required this.fullName, this.email, this.phone, @JsonKey(name: 'company_name') this.companyName, @JsonKey(unknownEnumValue: LeadStatus.newLead) required this.status, @JsonKey(unknownEnumValue: LeadPriority.medium) required this.priority, @JsonKey(name: 'assigned_to') this.assignedTo, @JsonKey(name: 'team_id') this.teamId, @JsonKey(name: 'next_follow_up') this.nextFollowUp, this.notes, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _Lead.fromJson(Map<String, dynamic> json) => _$LeadFromJson(json);

@override final  String id;
@override@JsonKey(name: 'organization_id') final  String? organizationId;
@override@JsonKey(name: 'full_name') final  String fullName;
@override final  String? email;
@override final  String? phone;
@override@JsonKey(name: 'company_name') final  String? companyName;
@override@JsonKey(unknownEnumValue: LeadStatus.newLead) final  LeadStatus status;
@override@JsonKey(unknownEnumValue: LeadPriority.medium) final  LeadPriority priority;
@override@JsonKey(name: 'assigned_to') final  String? assignedTo;
@override@JsonKey(name: 'team_id') final  String? teamId;
@override@JsonKey(name: 'next_follow_up') final  DateTime? nextFollowUp;
@override final  String? notes;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of Lead
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeadCopyWith<_Lead> get copyWith => __$LeadCopyWithImpl<_Lead>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lead&&(identical(other.id, id) || other.id == id)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.nextFollowUp, nextFollowUp) || other.nextFollowUp == nextFollowUp)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,organizationId,fullName,email,phone,companyName,status,priority,assignedTo,teamId,nextFollowUp,notes,createdAt,updatedAt);

@override
String toString() {
  return 'Lead(id: $id, organizationId: $organizationId, fullName: $fullName, email: $email, phone: $phone, companyName: $companyName, status: $status, priority: $priority, assignedTo: $assignedTo, teamId: $teamId, nextFollowUp: $nextFollowUp, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LeadCopyWith<$Res> implements $LeadCopyWith<$Res> {
  factory _$LeadCopyWith(_Lead value, $Res Function(_Lead) _then) = __$LeadCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'organization_id') String? organizationId,@JsonKey(name: 'full_name') String fullName, String? email, String? phone,@JsonKey(name: 'company_name') String? companyName,@JsonKey(unknownEnumValue: LeadStatus.newLead) LeadStatus status,@JsonKey(unknownEnumValue: LeadPriority.medium) LeadPriority priority,@JsonKey(name: 'assigned_to') String? assignedTo,@JsonKey(name: 'team_id') String? teamId,@JsonKey(name: 'next_follow_up') DateTime? nextFollowUp, String? notes,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$LeadCopyWithImpl<$Res>
    implements _$LeadCopyWith<$Res> {
  __$LeadCopyWithImpl(this._self, this._then);

  final _Lead _self;
  final $Res Function(_Lead) _then;

/// Create a copy of Lead
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? organizationId = freezed,Object? fullName = null,Object? email = freezed,Object? phone = freezed,Object? companyName = freezed,Object? status = null,Object? priority = null,Object? assignedTo = freezed,Object? teamId = freezed,Object? nextFollowUp = freezed,Object? notes = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Lead(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,companyName: freezed == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LeadStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as LeadPriority,assignedTo: freezed == assignedTo ? _self.assignedTo : assignedTo // ignore: cast_nullable_to_non_nullable
as String?,teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,nextFollowUp: freezed == nextFollowUp ? _self.nextFollowUp : nextFollowUp // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
