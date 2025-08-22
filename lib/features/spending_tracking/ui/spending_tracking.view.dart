import 'package:cloudwalk_teste/features/spending_tracking/spending_tracking.dart';
import 'package:cloudwalk_teste/features/spending_tracking/ui/widget/spendings_card.widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SpendingTrackingView extends StatefulWidget {
  const SpendingTrackingView({
    super.key,
  });

  @override
  State<SpendingTrackingView> createState() => _SpendingTrackingViewState();
}

class _SpendingTrackingViewState extends State<SpendingTrackingView> {
  late TextEditingController _commandController;

  @override
  void initState() {
    _commandController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _commandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spendings = context.watch<SpendingTrackingViewModel>().spendingsById;
    final isLoading = context.watch<SpendingTrackingViewModel>().isLoading;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Spendings'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.08),
          child: Column(
            children: [
              Expanded(
                child: spendings.isEmpty
                    ? const Center(
                        child: Text('No Spendings yet. Try adding it!'),
                      )
                    : ListView.builder(
                        itemCount: spendings.length,
                        itemBuilder: (context, index) {
                          final currentSpending = spendings.values.toList()[index];

                          return SpendingCard(
                            spending: currentSpending,
                          );
                        },
                      ),
              ),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _commandController,
                      minLines: 1,
                      maxLines: 5,
                      decoration: InputDecoration(
                        hintText: "Type here your command...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  isLoading
                      ? const SizedBox(
                          width: 32,
                          height: 32,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : IconButton(
                          icon: const Icon(Icons.send),
                          color: Theme.of(context).primaryColor,
                          onPressed: () async {
                            await context
                                .read<SpendingTrackingViewModel>()
                                .updateSpendingsByPrompt(_commandController.text);
                          },
                          tooltip: "Send",
                        ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
