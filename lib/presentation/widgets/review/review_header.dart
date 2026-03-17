import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/presentation/bloc/review/review_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewHeader extends StatelessWidget {
  const ReviewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      buildWhen: (p, c) =>
          p.loading != c.loading || p.queue.length != c.queue.length,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: WondrousPanel(
            padding: EdgeInsets.zero,
            radius: 24,
            backgroundColor: const Color(0xFF111821),
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              child: Row(
                children: [
                  const Icon(CupertinoIcons.clock),
                  const SizedBox(width: 8),
                  const Text(
                    'Review',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${state.queue.length} due',
                    style: TextStyle(
                      fontSize: 13,
                      color: CupertinoTheme.of(context)
                          .textTheme
                          .textStyle
                          .color
                          ?.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: state.loading
                        ? null
                        : () => context
                            .read<ReviewBloc>()
                            .add(const ReviewEvent.loadReview()),
                    child: const Icon(CupertinoIcons.refresh),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
