import 'package:eng_dictionary_ai/presentation/bloc/review/review_bloc.dart';
import 'package:eng_dictionary_ai/presentation/widgets/review/review_card_stack.dart';
import 'package:eng_dictionary_ai/presentation/widgets/review/review_error_content.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewBody extends StatelessWidget {
  const ReviewBody({super.key, this.resetKey});

  final int? resetKey;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      builder: (context, state) {
        if (state.loading && state.queue.isEmpty) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (state.error != null && state.queue.isEmpty) {
          return ReviewErrorContent(message: state.error!);
        }
        final card = state.currentCard;
        if (card == null) {
          return const Center(child: Text('No cards due.'));
        }
        final nextCard = state.queue.length > 1 ? state.queue[1] : null;
        return ReviewCardStack(
          card: card,
          nextCard: nextCard,
          onRateCard: (c, r) => context
              .read<ReviewBloc>()
              .add(ReviewEvent.rateCard(c, r)),
          resetKey: resetKey,
        );
      },
    );
  }
}
