import 'package:json_annotation/json_annotation.dart';

part 'session_model.g.dart';

// This model is for the list of sessions.
@JsonSerializable()
class Session {
  final int id;
  final String title;
  final String? description;
  final String startTime;
  final String endTime;
  final String? type;
  final String? event;
  final String? venue;

  Session({
    required this.id,
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    this.type,
    this.event,
    this.venue,
  });

  factory Session.fromJson(Map<String, dynamic> json) => _$SessionFromJson(json);

  Map<String, dynamic> toJson() => _$SessionToJson(this);
}
