import 'package:flutter/material.dart';
import 'package:knowevent/models/participant_model.dart';

class SessionParticipantCard extends StatelessWidget {
  final Participant participant;

  const SessionParticipantCard({super.key, required this.participant});

  String _formatRole(String role) {
    if (role.isEmpty) {
      return '';
    }
    return role[0].toUpperCase() + role.substring(1).toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Profile Picture
            CircleAvatar(
              radius: 32,
              backgroundImage: participant.profilePhoto != null
                  ? NetworkImage(participant.profilePhoto!)
                  : null,
              child: participant.profilePhoto == null
                  ? const Icon(Icons.person, size: 32, color: Colors.grey)
                  : null,
              backgroundColor: Colors.grey[200],
            ),
            const SizedBox(width: 16.0),
            // Participant Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    participant.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    _formatRole(participant.role),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.purple,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  if (participant.bio != null && participant.bio!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        participant.bio!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
                            ),
                      ),
                    ),
                  if (participant.email != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children: [
                          Icon(Icons.email_outlined, size: 16.0, color: Colors.grey[600]),
                          const SizedBox(width: 8.0),
                          Text(
                            participant.email!,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
