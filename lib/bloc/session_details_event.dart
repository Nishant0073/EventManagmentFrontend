import 'package:equatable/equatable.dart';

abstract class SessionDetailsEvent extends Equatable {
  const SessionDetailsEvent();

  @override
  List<Object> get props => [];
}

class FetchSessionDetails extends SessionDetailsEvent {
  final int sessionId;

  const FetchSessionDetails(this.sessionId);

  @override
  List<Object> get props => [sessionId];
}
