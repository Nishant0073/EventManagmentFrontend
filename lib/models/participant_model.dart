import 'package:json_annotation/json_annotation.dart';

part 'participant_model.g.dart';

@JsonSerializable()
class Participant {
  final int id;
  final String name;
  final String? bio;
  final String? profilePhoto;
  final String? email;
  final String? phone;
  final String? organization;
  final String role;

  Participant({
    required this.id,
    required this.name,
    this.bio,
    this.profilePhoto,
    this.email,
    this.phone,
    this.organization,
    required this.role,
  });

  factory Participant.fromJson(Map<String, dynamic> json) =>
      _$ParticipantFromJson(json);

  Map<String, dynamic> toJson() => _$ParticipantToJson(this);
}
