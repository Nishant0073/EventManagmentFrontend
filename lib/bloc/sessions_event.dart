import 'package:equatable/equatable.dart';

abstract class SessionsEvent extends Equatable {
  const SessionsEvent();

  @override
  List<Object> get props => [];
}

class FetchSessions extends SessionsEvent {
  final int eventId;

  const FetchSessions(this.eventId);

  @override
  List<Object> get props => [eventId];
}
