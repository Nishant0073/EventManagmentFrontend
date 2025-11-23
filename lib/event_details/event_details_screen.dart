import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:knowevent/bloc/event_details_bloc.dart';
import 'package:knowevent/bloc/event_details_event.dart';
import 'package:knowevent/bloc/event_details_state.dart';
import 'package:knowevent/participant_details/participant_details_screen.dart';
import 'package:knowevent/repositories/event_repository.dart';
import 'package:knowevent/session_details/session_details_screen.dart';
import 'package:knowevent/widgets/participant_card.dart';
import 'package:knowevent/widgets/session_card.dart';

class EventDetailsScreen extends StatelessWidget {
  final int eventId;

  const EventDetailsScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EventDetailsBloc(
        eventRepository: RepositoryProvider.of<EventRepository>(context),
      )..add(FetchEventDetails(eventId)),
      child: Scaffold(
        body: BlocBuilder<EventDetailsBloc, EventDetailsState>(
          builder: (context, state) {
            if (state is EventDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EventDetailsLoaded) {
              return DefaultTabController(
                length: 2,
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverAppBar(
                        title: Text(state.event.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                        pinned: true,
                        floating: true,
                        expandedHeight: 350.0,
                        flexibleSpace: FlexibleSpaceBar(
                          background: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                'https://images.unsplash.com/photo-1505373877841-8d25f7d46678?q=80&w=2012&auto=format&fit=crop',
                                fit: BoxFit.cover,
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 80.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.event.name,
                                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      '${DateFormat('MMM d').format(DateTime.parse(state.event.startDate))} - ${DateFormat('MMM d, yyyy').format(DateTime.parse(state.event.endDate))}',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            color: Colors.white70,
                                          ),
                                    ),
                                    const SizedBox(height: 16.0),
                                    Text(
                                      state.event.description,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: Colors.white.withOpacity(0.9),
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        bottom: const TabBar(
                          tabs: [
                            Tab(text: 'Schedule'),
                            Tab(text: 'People'),
                          ],
                        ),
                      ),
                    ];
                  },
                  body: TabBarView(
                    children: [
                      // Sessions Tab
                      ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: state.groupedSessions.keys.length,
                        itemBuilder: (context, index) {
                          final date = state.groupedSessions.keys.elementAt(index);
                          final sessions = state.groupedSessions[date]!;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
                                child: Text(
                                  DateFormat('EEEE, MMMM d').format(DateTime.parse(date)),
                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sessions.length,
                                itemBuilder: (context, sessionIndex) {
                                  final session = sessions[sessionIndex];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => SessionDetailsScreen(sessionId: session.id),
                                        ),
                                      );
                                    },
                                    child: SessionCard(session: session),
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      // Participants Tab
                      ListView.builder(
                        padding: const EdgeInsets.only(top: 8.0),
                        itemCount: state.participants.length,
                        itemBuilder: (context, index) {
                          final participant = state.participants[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ParticipantDetailsScreen(participant: participant),
                                ),
                              );
                            },
                            child: ParticipantCard(participant: participant),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is EventDetailsError) {
              return Center(child: Text(state.message));
            }
            return Container();
          },
        ),
      ),
    );
  }
}
