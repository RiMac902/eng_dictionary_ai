import 'package:eng_dictionary_ai/presentation/bloc/review/review_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewErrorContent extends StatelessWidget {
  const ReviewErrorContent({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final isNotionProps = message.contains('Notion columns') ||
        message.contains('Missing Notion properties');
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.exclamationmark_triangle,
              size: 48,
              color: CupertinoColors.systemOrange,
            ),
            const SizedBox(height: 16),
            Text(
              isNotionProps
                  ? 'Review needs SRS columns in Notion'
                  : 'Error',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: CupertinoTheme.of(context)
                    .textTheme
                    .textStyle
                    .color
                    ?.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 20),
            CupertinoButton(
              onPressed: () => context
                  .read<ReviewBloc>()
                  .add(const ReviewEvent.loadReview()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
