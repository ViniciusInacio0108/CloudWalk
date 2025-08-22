import 'package:cloudwalk_teste/features/spending_tracking/domain/spending.model.dart';
import 'package:flutter/material.dart';

class SpendingCard extends StatelessWidget {
  final SpendingModel spending;

  const SpendingCard({
    Key? key,
    required this.spending,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  spending.name.isNotEmpty ? spending.name : "Unnamed",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  spending.id.isNotEmpty ? 'Id: ${spending.id}' : "-",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              spending.description.isNotEmpty ? spending.description : "No description",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[800]),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  spending.date != null
                      ? "${spending.date!.day.toString().padLeft(2, '0')}/"
                          "${spending.date!.month.toString().padLeft(2, '0')}/"
                          "${spending.date!.year}"
                      : "No date",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                ),
                Text(
                  spending.amount != null ? "\$${spending.amount!.toStringAsFixed(2)}" : "-",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
