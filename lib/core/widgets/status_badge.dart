import 'package:flutter/material.dart';
import '../../models/lead.dart';

class StatusBadge extends StatelessWidget {
  final LeadStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color color;
    switch (status) {
      case LeadStatus.newLead:
        color = theme.colorScheme.primary;
        break;
      case LeadStatus.contacted:
        color = Colors.blue;
        break;
      case LeadStatus.qualified:
        color = Colors.purple;
        break;
      case LeadStatus.interested:
        color = Colors.orange;
        break;
      case LeadStatus.followUp:
        color = Colors.amber;
        break;
      case LeadStatus.converted:
        color = Colors.green;
        break;
      case LeadStatus.lost:
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: color == theme.colorScheme.primary ? Colors.black : Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
