import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:knowevent/models/session_model.dart';

class SessionCard extends StatelessWidget {
  final Session session;

  const SessionCard({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final startTime = DateTime.parse(session.startTime);
    final endTime = DateTime.parse(session.endTime);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Timeline element
            SizedBox(
              width: 80,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('HH:mm').format(startTime),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: VerticalDivider(
                      color: Colors.grey[300],
                      thickness: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('HH:mm').format(endTime),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ),
            // Session details
            Expanded(
              child: Card(
                elevation: 2.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  side: BorderSide(color: Colors.grey[200]!),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8.0),
                      if (session.venue != null)
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, size: 16.0, color: Colors.grey[600]),
                            const SizedBox(width: 8.0),
                            Text(session.venue!, style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      const SizedBox(height: 8.0),
                      if (session.type != null)
                        Chip(
                          label: Text(session.type!),
                          backgroundColor: Colors.purple.withOpacity(0.1),
                          labelStyle: const TextStyle(color: Colors.purple),
                          side: BorderSide.none,
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        ),
                    ],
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
