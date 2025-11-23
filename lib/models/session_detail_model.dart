import 'package:json_annotation/json_annotation.dart';
import 'package:knowevent/models/event_model.dart';
import 'package:knowevent/models/venue_model.dart';

part 'session_detail_model.g.dart';

// This model is for the detailed session view.
@JsonSerializable()
class SessionDetail {
  final int id;
  final String title;
  final String? description;
  final String startTime;
  final String endTime;
  final String? type;
  final Event event;
  final Venue venue;

  SessionDetail({
    required this.id,
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    this.type,
    required this.event,
    required this.venue,
  });

  factory SessionDetail.fromJson(Map<String, dynamic> json) =>
      _$SessionDetailFromJson(json);

  Map<String, dynamic> toJson() => _$SessionDetailToJson(this);
}
