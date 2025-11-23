import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:knowevent/bloc/events_bloc.dart';
import 'package:knowevent/bloc/events_event.dart';
import 'package:knowevent/bloc/events_state.dart';
import 'package:knowevent/event_details/event_details_screen.dart';
import 'package:knowevent/widgets/event_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<EventsBloc>().add(FetchEvents());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
      ),
      body: BlocBuilder<EventsBloc, EventsState>(
        builder: (context, state) {
          if (state is EventsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is EventsLoaded) {
            if (state.events.isEmpty) {
              return const Center(
                child: Text('No events found.'),
              );
            }
            return ListView.builder(
              itemCount: state.events.length,
              itemBuilder: (context, index) {
                final event = state.events[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EventDetailsScreen(eventId: event.id!),
                      ),
                    );
                  },
                  child: EventCard(event: event),
                );
              },
            );
          } else if (state is EventsError) {
            return Center(
              child: Text(state.message),
            );
          }
          return Container();
        },
      ),
    );
  }
}
