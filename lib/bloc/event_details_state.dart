import 'package:equatable/equatable.dart';
import 'package:knowevent/models/event_model.dart';
import 'package:knowevent/models/participant_model.dart';
import 'package:knowevent/models/session_model.dart';

abstract class EventDetailsState extends Equatable {
  const EventDetailsState();

  @override
  List<Object> get props => [];
}

class EventDetailsInitial extends EventDetailsState {}

class EventDetailsLoading extends EventDetailsState {}

class EventDetailsLoaded extends EventDetailsState {
  final Event event;
  // Changed from a flat list to a map to group sessions by date.
  final Map<String, List<Session>> groupedSessions;
  final List<Participant> participants;

  const EventDetailsLoaded({
    required this.event,
    required this.groupedSessions,
    required this.participants,
  });

  @override
  List<Object> get props => [event, groupedSessions, participants];
}

class EventDetailsError extends EventDetailsState {
  final String message;

  const EventDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
