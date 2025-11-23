import 'package:json_annotation/json_annotation.dart';

part 'venue_model.g.dart';

@JsonSerializable()
class Venue {
  final int id;
  final String name;
  final String? address;
  final String? description;
  final String? mapLink;

  Venue({
    required this.id,
    required this.name,
    this.address,
    this.description,
    this.mapLink,
  });

  factory Venue.fromJson(Map<String, dynamic> json) => _$VenueFromJson(json);

  Map<String, dynamic> toJson() => _$VenueToJson(this);
}
