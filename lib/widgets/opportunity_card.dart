import 'package:flutter/material.dart';

import '../models/opportunity_model.dart';

class OpportunityCard extends StatelessWidget {
  final OpportunityModel opportunity;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const OpportunityCard({
    super.key,
    required this.opportunity,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    child: Text(
                      opportunity.startupName.isNotEmpty
                          ? opportunity.startupName[0].toUpperCase()
                          : 'A',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      opportunity.startupName,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (onDelete != null)
                    IconButton(
                      onPressed: onDelete,
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                opportunity.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                opportunity.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(
                      Icons.category_outlined,
                      size: 16,
                    ),
                    label: Text(opportunity.category),
                  ),
                  Chip(
                    avatar: const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                    ),
                    label: Text(opportunity.location),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Deadline: ${opportunity.deadline.day}/'
                '${opportunity.deadline.month}/'
                '${opportunity.deadline.year}',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}