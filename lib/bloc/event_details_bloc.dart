import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:knowevent/bloc/event_details_event.dart';
import 'package:knowevent/bloc/event_details_state.dart';
import 'package:knowevent/models/event_model.dart';
import 'package:knowevent/models/participant_model.dart';
import 'package:knowevent/models/session_model.dart';
import 'package:knowevent/repositories/event_repository.dart';

class EventDetailsBloc extends Bloc<EventDetailsEvent, EventDetailsState> {
  final EventRepository eventRepository;

  EventDetailsBloc({required this.eventRepository}) : super(EventDetailsInitial()) {
    on<FetchEventDetails>((event, emit) async {
      emit(EventDetailsLoading());
      try {
        final futureEvent = eventRepository.getEvent(event.eventId);
        final futureSessions = eventRepository.getEventSessions(event.eventId);
        final futureParticipants = eventRepository.getEventParticipants(event.eventId);

        final results = await Future.wait([
          futureEvent,
          futureSessions,
          futureParticipants,
        ]);

        final eventDetails = results[0] as Event;
        final sessions = results[1] as List<Session>;
        final participants = results[2] as List<Participant>;

        // Sort the sessions by start time
        sessions.sort((a, b) => DateTime.parse(a.startTime).compareTo(DateTime.parse(b.startTime)));

        // Group sessions by date
        final Map<String, List<Session>> groupedSessions = {};
        for (var session in sessions) {
          final dateKey = DateFormat('yyyy-MM-dd').format(DateTime.parse(session.startTime));
          if (!groupedSessions.containsKey(dateKey)) {
            groupedSessions[dateKey] = [];
          }
          groupedSessions[dateKey]!.add(session);
        }

        emit(EventDetailsLoaded(
          event: eventDetails,
          groupedSessions: groupedSessions,
          participants: participants,
        ));
      } catch (e) {
        emit(const EventDetailsError('Failed to fetch event details'));
      }
    });
  }
}
