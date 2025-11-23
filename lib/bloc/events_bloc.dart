import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knowevent/repositories/event_repository.dart';
import 'events_event.dart';
import 'events_state.dart';

class EventsBloc extends Bloc<EventsEvent, EventsState> {
  final EventRepository eventRepository;

  EventsBloc({required this.eventRepository}) : super(EventsInitial()) {
    on<FetchEvents>((event, emit) async {
      emit(EventsLoading());
      try {
        // Fetch the list of all events
        final events = await eventRepository.getEvents();
        emit(EventsLoaded(events));
      } catch (e) {
        emit(const EventsError('Failed to fetch events'));
      }
    });
  }
}
