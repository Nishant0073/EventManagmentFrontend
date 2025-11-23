import 'package:equatable/equatable.dart';
import 'package:knowevent/models/event_model.dart';

abstract class EventsEvent extends Equatable {
  const EventsEvent();

  @override
  List<Object> get props => [];
}

class FetchEvents extends EventsEvent {}

class CreateEvent extends EventsEvent {
  final Event event;

  const CreateEvent(this.event);

  @override
  List<Object> get props => [event];
}
