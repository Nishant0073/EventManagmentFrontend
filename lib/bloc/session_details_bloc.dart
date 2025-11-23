import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knowevent/models/participant_model.dart';
import 'package:knowevent/models/session_detail_model.dart';
import 'package:knowevent/repositories/event_repository.dart';
import 'session_details_event.dart';
import 'session_details_state.dart';

class SessionDetailsBloc extends Bloc<SessionDetailsEvent, SessionDetailsState> {
  final EventRepository eventRepository;

  SessionDetailsBloc({required this.eventRepository}) : super(SessionDetailsInitial()) {
    on<FetchSessionDetails>((event, emit) async {
      emit(SessionDetailsLoading());
      try {
        final futureSessionDetails = eventRepository.getSessionDetails(event.sessionId);
        final futureSessionParticipants = eventRepository.getSessionParticipants(event.sessionId);

        final results = await Future.wait([
          futureSessionDetails,
          futureSessionParticipants,
        ]);

        final sessionDetails = results[0] as SessionDetail;
        final sessionParticipants = results[1] as List<Participant>;

        emit(SessionDetailsLoaded(
          session: sessionDetails,
          participants: sessionParticipants,
        ));
      } catch (e) {
        emit(const SessionDetailsError('Failed to fetch session details'));
      }
    });
  }
}
