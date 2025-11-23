// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionDetail _$SessionDetailFromJson(Map<String, dynamic> json) =>
    SessionDetail(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      type: json['type'] as String?,
      event: Event.fromJson(json['event'] as Map<String, dynamic>),
      venue: Venue.fromJson(json['venue'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SessionDetailToJson(SessionDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'type': instance.type,
      'event': instance.event,
      'venue': instance.venue,
    };
