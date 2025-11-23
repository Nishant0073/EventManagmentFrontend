import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:knowevent/bloc/session_details_bloc.dart';
import 'package:knowevent/bloc/session_details_event.dart';
import 'package:knowevent/bloc/session_details_state.dart';
import 'package:knowevent/participant_details/participant_details_screen.dart';
import 'package:knowevent/repositories/event_repository.dart';
import 'package:knowevent/widgets/session_participant_card.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SessionDetailsScreen extends StatelessWidget {
  final int sessionId;

  const SessionDetailsScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SessionDetailsBloc(
        eventRepository: RepositoryProvider.of<EventRepository>(context),
      )..add(FetchSessionDetails(sessionId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Session Details'),
        ),
        body: BlocBuilder<SessionDetailsBloc, SessionDetailsState>(
          builder: (context, state) {
            if (state is SessionDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SessionDetailsLoaded) {
              final session = state.session;
              final participants = state.participants;

              return ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  // Header
                  _buildHeader(context, session),
                  const SizedBox(height: 24.0),

                  // Description
                  if (session.description != null)
                    _buildSection(
                      context,
                      'About this session',
                      Text(session.description!),
                    ),

                  // Venue Details
                  if (session.venue != null)
                    _buildSection(
                      context,
                      'Location',
                      _buildVenueDetails(context, session.venue),
                    ),

                  // Participants
                  if (participants.isNotEmpty)
                    _buildSection(
                      context,
                      'Speakers & Guests',
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: participants.length,
                        itemBuilder: (context, index) {
                          final participant = participants[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ParticipantDetailsScreen(participant: participant),
                                ),
                              );
                            },
                            child: SessionParticipantCard(participant: participant),
                          );
                        },
                      ),
                    ),
                ],
              );
            } else if (state is SessionDetailsError) {
              return Center(child: Text(state.message));
            }
            return Container();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, dynamic session) {
    final startTime = DateFormat('HH:mm').format(DateTime.parse(session.startTime));
    final endTime = DateFormat('HH:mm').format(DateTime.parse(session.endTime));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          session.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16.0),
        Row(
          children: [
            const Icon(Icons.access_time, size: 20.0, color: Colors.grey),
            const SizedBox(width: 8.0),
            Text(
              '$startTime - $endTime',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Spacer(),
            if (session.type != null)
              Chip(
                label: Text(session.type!),
                backgroundColor: Colors.purple.withOpacity(0.1),
                labelStyle: const TextStyle(color: Colors.purple),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16.0),
        content,
        const SizedBox(height: 24.0),
      ],
    );
  }

  Widget _buildVenueDetails(BuildContext context, dynamic venue) {
    String? embeddableMapUrl;
    if (venue.address != null) {
      embeddableMapUrl = 'https://maps.google.com/maps?q=${Uri.encodeComponent(venue.address!)}&output=embed';
    }

    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(venue.name, style: Theme.of(context).textTheme.titleMedium),
            if (venue.address != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(venue.address!),
              ),
            if (embeddableMapUrl != null)
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: WebViewWidget(
                      controller: WebViewController()..loadRequest(Uri.parse(embeddableMapUrl)),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
