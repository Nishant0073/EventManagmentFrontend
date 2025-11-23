import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knowevent/repositories/event_repository.dart';
import 'sessions_event.dart';
import 'sessions_state.dart';

class SessionsBloc extends Bloc<SessionsEvent, SessionsState> {
  final EventRepository eventRepository;

  SessionsBloc({required this.eventRepository}) : super(SessionsInitial()) {
    on<FetchSessions>((event, emit) async {
      emit(SessionsLoading());
      try {
        final sessions = await eventRepository.getEventSessions(event.eventId);
        emit(SessionsLoaded(sessions));
      } catch (e) {
        emit(SessionsError('Failed to fetch sessions'));
      }
    });
  }
}
