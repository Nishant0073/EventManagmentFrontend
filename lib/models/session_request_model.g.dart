// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionRequest _$SessionRequestFromJson(Map<String, dynamic> json) =>
    SessionRequest(
      title: json['title'] as String,
      description: json['description'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      event: (json['event'] as num).toInt(),
      venue: (json['venue'] as num).toInt(),
      type: json['type'] as String,
    );

Map<String, dynamic> _$SessionRequestToJson(SessionRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'description': instance.description,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'event': instance.event,
      'venue': instance.venue,
      'type': instance.type,
    };
