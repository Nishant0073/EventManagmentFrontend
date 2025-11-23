import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'event_model.g.dart';

@JsonSerializable()
class Event extends Equatable {
  final int? id;
  final String name;
  final String startDate;
  final String endDate;
  final String description;

  const Event({
    this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.description,
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);

  Map<String, dynamic> toJson() => _$EventToJson(this);

  @override
  List<Object?> get props => [id, name, startDate, endDate, description];
}
