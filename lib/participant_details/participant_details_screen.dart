import 'package:flutter/material.dart';
import 'package:knowevent/models/participant_model.dart';

class ParticipantDetailsScreen extends StatelessWidget {
  final Participant participant;

  const ParticipantDetailsScreen({super.key, required this.participant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(participant.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (participant.profilePhoto != null)
                    Image.network(
                      participant.profilePhoto!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[800]),
                    )
                  else
                    Container(color: Colors.grey[800]),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black87, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  _buildDetailItem(context, 'Role', participant.role, Icons.work_outline),
                  if (participant.bio != null)
                    _buildDetailItem(context, 'Bio', participant.bio!, Icons.info_outline),
                  if (participant.email != null)
                    _buildDetailItem(context, 'Email', participant.email!, Icons.email_outlined),
                  if (participant.phone != null)
                    _buildDetailItem(context, 'Phone', participant.phone!, Icons.phone_outlined),
                  if (participant.organization != null)
                    _buildDetailItem(context, 'Organization', participant.organization!, Icons.business_outlined),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(BuildContext context, String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.purple, size: 28),
          const SizedBox(width: 20.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5, fontSize: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
