import 'package:equatable/equatable.dart';
import 'package:knowevent/models/participant_model.dart';
import 'package:knowevent/models/session_detail_model.dart';

abstract class SessionDetailsState extends Equatable {
  const SessionDetailsState();

  @override
  List<Object> get props => [];
}

class SessionDetailsInitial extends SessionDetailsState {}

class SessionDetailsLoading extends SessionDetailsState {}

class SessionDetailsLoaded extends SessionDetailsState {
  final SessionDetail session;
  final List<Participant> participants;

  const SessionDetailsLoaded({required this.session, required this.participants});

  @override
  List<Object> get props => [session, participants];
}

class SessionDetailsError extends SessionDetailsState {
  final String message;

  const SessionDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
