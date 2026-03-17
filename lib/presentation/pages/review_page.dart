import 'package:eng_dictionary_ai/presentation/bloc/review/review_bloc.dart';
import 'package:eng_dictionary_ai/presentation/widgets/review/review_body.dart';
import 'package:eng_dictionary_ai/presentation/widgets/review/review_header.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  int _errorResetKey = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReviewBloc>().add(const ReviewEvent.loadReview());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReviewBloc, ReviewState>(
      listenWhen: (prev, curr) => curr.error != null && curr.error != prev.error,
      listener: (context, state) {
        if (state.error != null) {
          setState(() => _errorResetKey++);
          showCupertinoDialog(
            context: context,
            builder: (ctx) => CupertinoAlertDialog(
              title: const Text('Error'),
              content: Text(state.error!),
              actions: [
                CupertinoDialogAction(
                  child: const Text('OK'),
                  onPressed: () {
                    Navigator.pop(ctx);
                    context.read<ReviewBloc>().add(const ReviewEvent.clearError());
                  },
                ),
              ],
            ),
          );
        }
      },
      child: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.transparent,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const ReviewHeader(),
              Expanded(
                child: ReviewBody(resetKey: _errorResetKey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
