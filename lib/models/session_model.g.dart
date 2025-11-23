// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Session _$SessionFromJson(Map<String, dynamic> json) => Session(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  description: json['description'] as String?,
  startTime: json['startTime'] as String,
  endTime: json['endTime'] as String,
  type: json['type'] as String?,
  event: json['event'] as String?,
  venue: json['venue'] as String?,
);

Map<String, dynamic> _$SessionToJson(Session instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'startTime': instance.startTime,
  'endTime': instance.endTime,
  'type': instance.type,
  'event': instance.event,
  'venue': instance.venue,
};
