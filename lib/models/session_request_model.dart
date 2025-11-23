import 'package:json_annotation/json_annotation.dart';

part 'session_request_model.g.dart';

@JsonSerializable()
class SessionRequest {
  final String title;
  final String description;
  final String startTime;
  final String endTime;
  final int event;
  final int venue;
  final String type;

  SessionRequest({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.event,
    required this.venue,
    required this.type,
  });

  factory SessionRequest.fromJson(Map<String, dynamic> json) => _$SessionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SessionRequestToJson(this);
}
