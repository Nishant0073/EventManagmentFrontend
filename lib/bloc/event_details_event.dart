import 'package:equatable/equatable.dart';

abstract class EventDetailsEvent extends Equatable {
  const EventDetailsEvent();

  @override
  List<Object> get props => [];
}

class FetchEventDetails extends EventDetailsEvent {
  final int eventId;

  const FetchEventDetails(this.eventId);

  @override
  List<Object> get props => [eventId];
}
