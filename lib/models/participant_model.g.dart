// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Participant _$ParticipantFromJson(Map<String, dynamic> json) => Participant(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  bio: json['bio'] as String?,
  profilePhoto: json['profilePhoto'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  organization: json['organization'] as String?,
  role: json['role'] as String,
);

Map<String, dynamic> _$ParticipantToJson(Participant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'bio': instance.bio,
      'profilePhoto': instance.profilePhoto,
      'email': instance.email,
      'phone': instance.phone,
      'organization': instance.organization,
      'role': instance.role,
    };
